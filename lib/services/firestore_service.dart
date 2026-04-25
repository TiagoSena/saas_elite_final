import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:saas_elite_final/models/property.dart';

class FirestoreService {
  final CollectionReference _propertyCollection = FirebaseFirestore.instance.collection('properties');

  Future<List<Property>> getProperties() async {
    QuerySnapshot snapshot = await _propertyCollection.get();
    return snapshot.docs.map((doc) => Property.fromMap(doc.data() as Map<String, dynamic>, doc.id)).toList();
  }

  Future<void> addProperty(Property property) async {
    await _propertyCollection.add(property.toMap());
  }

  Future<void> updateProperty(Property property) async {
    await _propertyCollection.doc(property.id).update(property.toMap());
  }

  Future<void> deleteProperty(String id) async {
    await _propertyCollection.doc(id).delete();
  }
}
