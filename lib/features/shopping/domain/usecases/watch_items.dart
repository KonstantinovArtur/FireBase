import '../entities/shopping_item.dart';
import '../repositories/shopping_repository.dart';

class WatchItems {
  final ShoppingRepository repo;
  WatchItems(this.repo);

  Stream<List<ShoppingItem>> call(String uid) => repo.watchItems(uid);
}
