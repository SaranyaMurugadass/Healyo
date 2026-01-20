import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/lab_test_model.dart';

class BookingProvider with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  // Create a new booking
  Future<void> createBooking({
    required List<LabTest> tests,
    required String selectedTimeSlot,
    required String address,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      final user = _auth.currentUser;
      if (user == null) throw Exception('User not logged in');

      final totalAmount = tests.fold(
        0.0,
        (sum, test) => sum + (test.discountPrice * test.cartQuantity),
      );

      final bookingData = {
        'userId': user.uid,
        'tests': tests
            .map((test) => {
                  'id': test.id,
                  'name': test.name,
                  'quantity': test.cartQuantity,
                  'price': test.discountPrice,
                })
            .toList(),
        'totalAmount': totalAmount,
        'status': 'pending',
        'selectedTimeSlot': selectedTimeSlot,
        'bookingDate': Timestamp.now(),
        'address': address,
        'paymentStatus': 'pending',
      };

      await _firestore.collection('bookings').add(bookingData);

      // Update user's bookings
      await _firestore.collection('users').doc(user.uid).update({
        'bookings': FieldValue.arrayUnion([bookingData]),
      });

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  // Get user's bookings
  Stream<List<Map<String, dynamic>>> getUserBookings() {
    final user = _auth.currentUser;
    if (user == null) throw Exception('User not logged in');

    return _firestore
        .collection('bookings')
        .where('userId', isEqualTo: user.uid)
        .orderBy('bookingDate', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => {
                  'id': doc.id,
                  ...doc.data(),
                })
            .toList());
  }

  // Update booking status
  Future<void> updateBookingStatus(String bookingId, String status) async {
    try {
      await _firestore.collection('bookings').doc(bookingId).update({
        'status': status,
      });
    } catch (e) {
      rethrow;
    }
  }

  // Update payment status
  Future<void> updatePaymentStatus(String bookingId, String status) async {
    try {
      await _firestore.collection('bookings').doc(bookingId).update({
        'paymentStatus': status,
      });
    } catch (e) {
      rethrow;
    }
  }
}
