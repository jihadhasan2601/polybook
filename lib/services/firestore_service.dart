import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/book_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<BookModel>> getSemesterBooks({
    required String department,
    required String semester,
  }) {
    return _firestore
        .collection('departments')
        .doc(department)
        .collection('semesters')
        .doc(semester)
        .collection('books')
        .where('isAvailable', isEqualTo: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) => BookModel.fromMap(doc.data()))
        .toList());
  }
}