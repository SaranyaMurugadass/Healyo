import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:healyo/models/medicine_model.dart';
import 'package:healyo/models/awareness_post_model.dart';
import 'package:healyo/models/lab_test_model.dart'; // Add this line
class MedicareService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<Medicine>> getMedicines() {
    return _firestore.collection('medicines').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => Medicine.fromFirestore(doc.data())).toList());
  }

  Stream<List<AwarenessPost>> getPosts() {
    return _firestore.collection('posts').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => AwarenessPost.fromFirestore(doc.data())).toList());
  }

  // Inside MedicareService class
  Future<List<LabTest>> getLabTests() async {
    QuerySnapshot snapshot = await _firestore.collection('lab_tests').get();
    return snapshot.docs.map((doc) => LabTest.fromFirestore(doc.data() as Map<String, dynamic>)).toList();
  }
}