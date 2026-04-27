import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CrudService {
  final CollectionReference contacts =
      FirebaseFirestore.instance.collection('contacts');

  String get userId => FirebaseAuth.instance.currentUser!.uid;

  Future<void> addContact({
    required String name,
    required String phone,
    required String email,
  }) {
    return contacts.add({
      'name': name,
      'phone': phone,
      'email': email,
      'userId': userId,
      'createdAt': Timestamp.now(),
    });
  }

  Stream<QuerySnapshot> getContacts() {
    return contacts
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Future<void> updateContact({
    required String id,
    required String name,
    required String phone,
    required String email,
  }) {
    return contacts.doc(id).update({
      'name': name,
      'phone': phone,
      'email': email,
    });
  }

  Future<void> deleteContact(String id) {
    return contacts.doc(id).delete();
  }
}