import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreShoppingDataSource {
  final FirebaseFirestore _db;
  FirestoreShoppingDataSource(this._db);

  CollectionReference<Map<String, dynamic>> _ref(String uid) {
    return _db.collection('users').doc(uid).collection('shopping_items');
  }

  Stream<List<QueryDocumentSnapshot<Map<String, dynamic>>>> watch(String uid) {
    return _ref(uid).orderBy('createdAt', descending: true).snapshots().map((s) => s.docs);
  }

  Future<void> add(String uid, String name, int quantity) async {
    await _ref(uid).add({
      'name': name,
      'quantity': quantity,
      'isBought': false,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> toggle(String uid, String itemId, bool newValue) async {
    await _ref(uid).doc(itemId).update({'isBought': newValue});
  }

  Future<void> delete(String uid, String itemId) async {
    await _ref(uid).doc(itemId).delete();
  }
}
