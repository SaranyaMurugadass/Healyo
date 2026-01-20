import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/lab_test_model.dart';
import 'dart:async';

class LabTestProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  List<LabTest> _labTests = [];
  final StreamController<List<LabTest>> _labTestsController =
      StreamController<List<LabTest>>.broadcast();
  Stream<List<LabTest>> get _labTestsStream => _labTestsController.stream;
  List<LabTest> _filteredTests = [];
  String _selectedCategory = 'All';
  String _searchQuery = '';
  bool _isLoading = false;

  List<LabTest> get labTests => _labTests;
  List<LabTest> get filteredTests => _filteredTests;
  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  bool get isLoading => _isLoading;

  // Get all lab tests from Firestore
  Future<void> fetchLabTests() async {
    _isLoading = true;
    notifyListeners();

    try {
      final QuerySnapshot snapshot =
          await _firestore.collection('lab_tests').get();

      if (snapshot.docs.isEmpty) {
        // If no tests in Firestore, add default tests
        await _addDefaultTests();
        _labTests = await _getTestsFromFirestore();
      } else {
        _labTests = snapshot.docs
            .map((doc) =>
                LabTest.fromFirestore(doc.data() as Map<String, dynamic>))
            .toList();
      }

      _filterTests();
    } catch (e) {
      debugPrint('Error fetching lab tests: $e');
      _labTests = _getDefaultLabTests();
      _filterTests();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Add default tests to Firestore
  Future<void> _addDefaultTests() async {
    final defaultTests = _getDefaultLabTests();
    final batch = _firestore.batch();

    for (var test in defaultTests) {
      final docRef = _firestore.collection('lab_tests').doc();
      batch.set(docRef, test.toFirestore());
    }

    await batch.commit();
  }

  // Get tests from Firestore
  Future<List<LabTest>> _getTestsFromFirestore() async {
    final snapshot = await _firestore.collection('lab_tests').get();
    return snapshot.docs
        .map((doc) => LabTest.fromFirestore(doc.data() as Map<String, dynamic>))
        .toList();
  }

  // Set selected category and filter tests
  void setSelectedCategory(String category) {
    _selectedCategory = category;
    _filterTests();
    notifyListeners();
  }

  // Set search query and filter tests
  void setSearchQuery(String query) {
    _searchQuery = query.toLowerCase();
    _filterTests();
    notifyListeners();
  }

  // Filter tests based on category and search query
  void _filterTests() {
    _filteredTests = _labTests.where((test) {
      final matchesCategory =
          _selectedCategory == 'All' || test.category == _selectedCategory;
      final matchesSearch = _searchQuery.isEmpty ||
          test.name.toLowerCase().contains(_searchQuery) ||
          test.description.toLowerCase().contains(_searchQuery) ||
          test.category.toLowerCase().contains(_searchQuery);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  // Add test to cart
  void addToCart(LabTest test) {
    final index = _labTests.indexWhere((t) => t.id == test.id);
    if (index != -1) {
      _labTests[index].cartQuantity++;
      _filterTests();
      notifyListeners();
    }
  }

  // Remove test from cart
  void removeFromCart(LabTest test) {
    final index = _labTests.indexWhere((t) => t.id == test.id);
    if (index != -1 && _labTests[index].cartQuantity > 0) {
      _labTests[index].cartQuantity--;
      _filterTests();
      notifyListeners();
    }
  }

  // Get cart items
  List<LabTest> getCartItems() {
    return _labTests.where((test) => test.cartQuantity > 0).toList();
  }

  // Get total cart amount
  double getCartTotal() {
    return _labTests.fold(
        0, (sum, test) => sum + (test.discountPrice * test.cartQuantity));
  }

  // Clear cart
  void clearCart() {
    for (var test in _labTests) {
      test.cartQuantity = 0;
    }
    _filterTests();
    notifyListeners();
  }

  // Default lab tests
  List<LabTest> _getDefaultLabTests() {
    return [
      LabTest(
        id: '1',
        name: 'Complete Health Checkup',
        description:
            'Comprehensive health checkup including blood tests, urine tests, and basic vitals',
        price: 2500,
        discountPrice: 1999,
        timeRequired: '2-3 hours',
        homeCollection: true,
        popular: true,
        category: 'Health Packages',
        sampleType: 'Blood, Urine',
        fastingRequired: 'Yes',
        parameters: [
          'CBC',
          'Lipid Profile',
          'Liver Function',
          'Kidney Function',
          'Blood Sugar'
        ],
        labName: 'HealYO Labs',
        certifications: ['NABL', 'ISO'],
      ),
      LabTest(
        id: '2',
        name: 'Diabetes Profile',
        description:
            'Complete diabetes screening including HbA1c, fasting and postprandial blood sugar',
        price: 1200,
        discountPrice: 999,
        timeRequired: '1-2 hours',
        homeCollection: true,
        popular: true,
        category: 'Diabetes',
        sampleType: 'Blood',
        fastingRequired: 'Yes',
        parameters: [
          'HbA1c',
          'Fasting Blood Sugar',
          'Postprandial Blood Sugar'
        ],
        labName: 'HealYO Labs',
        certifications: ['NABL', 'ISO'],
      ),
      LabTest(
        id: '3',
        name: 'Thyroid Profile',
        description: 'Complete thyroid function test including T3, T4, and TSH',
        price: 1500,
        discountPrice: 1299,
        timeRequired: '1-2 hours',
        homeCollection: true,
        popular: true,
        category: 'Thyroid',
        sampleType: 'Blood',
        fastingRequired: 'No',
        parameters: ['T3', 'T4', 'TSH'],
        labName: 'HealYO Labs',
        certifications: ['NABL', 'ISO'],
      ),
      LabTest(
        id: '4',
        name: 'COVID-19 RT-PCR Test',
        description: 'RT-PCR test for COVID-19 detection',
        price: 2000,
        discountPrice: 1799,
        timeRequired: '24-48 hours',
        homeCollection: true,
        popular: true,
        category: 'COVID-19',
        sampleType: 'Nasal Swab',
        fastingRequired: 'No',
        parameters: ['SARS-CoV-2 RNA'],
        labName: 'HealYO Labs',
        certifications: ['NABL', 'ISO'],
      ),
      LabTest(
        id: '5',
        name: 'Basic Blood Test',
        description: 'Basic blood test including CBC and ESR',
        price: 800,
        discountPrice: 699,
        timeRequired: '1 hour',
        homeCollection: true,
        popular: true,
        category: 'Blood Tests',
        sampleType: 'Blood',
        fastingRequired: 'No',
        parameters: ['CBC', 'ESR'],
        labName: 'HealYO Labs',
        certifications: ['NABL', 'ISO'],
      ),
    ];
  }

  // Search tests by name
  Stream<List<LabTest>> searchTests(String query) {
    if (query.isEmpty) {
      return _labTestsStream;
    }
    return _labTestsStream.map((tests) => tests
        .where((test) => test.name.toLowerCase().contains(query.toLowerCase()))
        .toList());
  }

  // Filter tests by category
  Stream<List<LabTest>> filterTestsByCategory(String category) {
    if (category == 'All') {
      return _labTestsStream;
    }
    return _labTestsStream.map(
        (tests) => tests.where((test) => test.category == category).toList());
  }

  // Get all categories
  Stream<List<String>> getCategories() {
    return _labTestsStream.map((tests) {
      final categories = tests.map((test) => test.category).toSet().toList();
      categories.insert(0, 'All');
      return categories;
    });
  }

  void setCategory(String category) {
    _selectedCategory = category;
    filterTestsByCategory(category);
    notifyListeners();
  }
}
