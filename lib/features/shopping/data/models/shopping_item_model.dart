import '../../domain/entities/shopping_item.dart';

class ShoppingItemModel extends ShoppingItem {
  const ShoppingItemModel({
    required super.id,
    required super.name,
    required super.quantity,
    required super.isBought,
  });

  factory ShoppingItemModel.fromMap(String id, Map<String, dynamic> map) {
    return ShoppingItemModel(
      id: id,
      name: (map['name'] ?? '').toString(),
      quantity: (map['quantity'] ?? 1) as int,
      isBought: (map['isBought'] ?? false) as bool,
    );
  }
}
