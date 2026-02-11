import '../../domain/entities/shopping_item.dart';
import '../../domain/repositories/shopping_repository.dart';
import '../datasources/firestore_shopping_datasource.dart';
import '../models/shopping_item_model.dart';

class ShoppingRepositoryImpl implements ShoppingRepository {
  final FirestoreShoppingDataSource ds;
  ShoppingRepositoryImpl(this.ds);

  @override
  Stream<List<ShoppingItem>> watchItems(String uid) {
    return ds.watch(uid).map((docs) {
      return docs.map((d) => ShoppingItemModel.fromMap(d.id, d.data())).toList();
    });
  }

  @override
  Future<void> addItem(String uid, String name, int quantity) => ds.add(uid, name, quantity);

  @override
  Future<void> toggleBought(String uid, String itemId, bool newValue) => ds.toggle(uid, itemId, newValue);

  @override
  Future<void> deleteItem(String uid, String itemId) => ds.delete(uid, itemId);
}
