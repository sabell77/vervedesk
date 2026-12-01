import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/service_item.dart';

class FirestoreService {
  final _servicesRef = FirebaseFirestore.instance.collection('services');

  // CREATE
  Future<void> createService({
    required String title,
    required String description,
    required String iconKey,
    required String createdBy,
  }) async {
    await _servicesRef.add({
      'title': title.trim(),
      'description': description.trim(),
      'iconKey': iconKey,
      'createdBy': createdBy,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // READ (Real-time stream ordered by most recently updated)
  Stream<List<ServiceItem>> streamServices() {
    return _servicesRef
        .orderBy('updatedAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
          .map((doc) => ServiceItem.fromFirestore(doc))
          .toList(),
    );
  }

  // UPDATE
  Future<void> updateService({
    required String serviceId,
    required String title,
    required String description,
    required String iconKey,
  }) async {
    await _servicesRef.doc(serviceId).update({
      'title': title.trim(),
      'description': description.trim(),
      'iconKey': iconKey,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // DELETE
  Future<void> deleteService(String serviceId) async {
    await _servicesRef.doc(serviceId).delete();
  }
}