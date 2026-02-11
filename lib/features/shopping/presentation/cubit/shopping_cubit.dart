import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/add_item.dart';
import '../../domain/usecases/delete_item.dart';
import '../../domain/usecases/toggle_bought.dart';
import '../../domain/usecases/watch_items.dart';
import 'shopping_state.dart';

class ShoppingCubit extends Cubit<ShoppingState> {
  final WatchItems _watchItems;
  final AddItem _addItem;
  final ToggleBought _toggleBought;
  final DeleteItem _deleteItem;

  StreamSubscription? _sub;
  String? _uid;

  ShoppingCubit({
    required WatchItems watchItems,
    required AddItem addItem,
    required ToggleBought toggleBought,
    required DeleteItem deleteItem,
  })  : _watchItems = watchItems,
        _addItem = addItem,
        _toggleBought = toggleBought,
        _deleteItem = deleteItem,
        super(const ShoppingState());

  void start(String uid) {
    _uid = uid;
    emit(state.copyWith(loading: true, error: null));
    _sub?.cancel();
    _sub = _watchItems(uid).listen(
      (items) => emit(state.copyWith(items: items, loading: false, error: null)),
      onError: (e) => emit(state.copyWith(loading: false, error: e.toString())),
    );
  }

  Future<void> add(String name, int quantity) async {
    final uid = _uid;
    if (uid == null) return;
    await _addItem(uid, name.trim(), quantity);
  }

  Future<void> toggle(String itemId, bool newValue) async {
    final uid = _uid;
    if (uid == null) return;
    await _toggleBought(uid, itemId, newValue);
  }

  Future<void> delete(String itemId) async {
    final uid = _uid;
    if (uid == null) return;
    await _deleteItem(uid, itemId);
  }

  @override
  Future<void> close() {
    _sub?.cancel();
    return super.close();
  }
}
