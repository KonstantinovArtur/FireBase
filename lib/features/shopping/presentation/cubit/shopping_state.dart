import 'package:equatable/equatable.dart';
import '../../domain/entities/shopping_item.dart';

class ShoppingState extends Equatable {
  final List<ShoppingItem> items;
  final bool loading;
  final String? error;

  const ShoppingState({
    this.items = const [],
    this.loading = false,
    this.error,
  });

  ShoppingState copyWith({
    List<ShoppingItem>? items,
    bool? loading,
    String? error,
  }) {
    return ShoppingState(
      items: items ?? this.items,
      loading: loading ?? this.loading,
      error: error,
    );
  }

  @override
  List<Object?> get props => [items, loading, error];
}
