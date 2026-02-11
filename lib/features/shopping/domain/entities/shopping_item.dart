import 'package:equatable/equatable.dart';

class ShoppingItem extends Equatable {
  final String id;
  final String name;
  final int quantity;
  final bool isBought;

  const ShoppingItem({
    required this.id,
    required this.name,
    required this.quantity,
    required this.isBought,
  });

  @override
  List<Object?> get props => [id, name, quantity, isBought];
}
