import '../repositories/shopping_repository.dart';

class AddItem {
  final ShoppingRepository repo;
  AddItem(this.repo);

  Future<void> call(String uid, String name, int quantity) => repo.addItem(uid, name, quantity);
}
