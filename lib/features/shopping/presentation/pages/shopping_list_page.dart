import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../cubit/shopping_cubit.dart';
import '../cubit/shopping_state.dart';

class ShoppingListPage extends StatefulWidget {
  const ShoppingListPage({super.key});

  @override
  State<ShoppingListPage> createState() => _ShoppingListPageState();
}

class _ShoppingListPageState extends State<ShoppingListPage> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final user = context.read<AuthCubit>().state.user;
    if (user != null) {
      context.read<ShoppingCubit>().start(user.uid);
    }
  }

  Future<void> _addDialog() async {
    final nameCtrl = TextEditingController();
    final qtyCtrl = TextEditingController(text: '1');

    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Добавить товар'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Название')),
            const SizedBox(height: 12),
            TextField(
              controller: qtyCtrl,
              decoration: const InputDecoration(labelText: 'Количество'),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Отмена')),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('Добавить')),
        ],
      ),
    );

    if (ok != true) return;

    final name = nameCtrl.text.trim();
    final qty = int.tryParse(qtyCtrl.text.trim()) ?? 1;
    if (name.isEmpty) return;

    await context.read<ShoppingCubit>().add(name, qty);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ShoppingCubit, ShoppingState>(
      listenWhen: (p, c) => p.error != c.error && c.error != null,
      listener: (context, state) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.error!)));
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Список покупок'),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () => context.read<AuthCubit>().logout(),
            )
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: _addDialog,
          child: const Icon(Icons.add),
        ),
        body: BlocBuilder<ShoppingCubit, ShoppingState>(
          builder: (context, state) {
            if (state.loading) return const Center(child: CircularProgressIndicator());
            if (state.items.isEmpty) {
              return const Center(child: Text('Список пуст. Нажми + чтобы добавить.'));
            }

            return ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: state.items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, i) {
                final item = state.items[i];
                return Card(
                  child: ListTile(
                    leading: Checkbox(
                      value: item.isBought,
                      onChanged: (v) => context.read<ShoppingCubit>().toggle(item.id, v ?? false),
                    ),
                    title: Text(
                      item.name,
                      style: TextStyle(
                        decoration: item.isBought ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    subtitle: Text('Количество: ${item.quantity}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => context.read<ShoppingCubit>().delete(item.id),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
