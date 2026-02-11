import '../repositories/shopping_repository.dart';

class ToggleBought {
  final ShoppingRepository repo;
  ToggleBought(this.repo);

  Future<void> call(String uid, String itemId, bool newValue) => repo.toggleBought(uid, itemId, newValue);
}
