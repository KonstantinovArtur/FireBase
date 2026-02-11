import '../entities/shopping_item.dart';

abstract class ShoppingRepository {
  Stream<List<ShoppingItem>> watchItems(String uid);
  Future<void> addItem(String uid, String name, int quantity);
  Future<void> toggleBought(String uid, String itemId, bool newValue);
  Future<void> deleteItem(String uid, String itemId);
}
