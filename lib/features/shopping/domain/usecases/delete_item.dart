import '../repositories/shopping_repository.dart';

class DeleteItem {
  final ShoppingRepository repo;
  DeleteItem(this.repo);

  Future<void> call(String uid, String itemId) => repo.deleteItem(uid, itemId);
}
