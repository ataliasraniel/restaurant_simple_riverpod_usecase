import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'cart_controller.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartState = ref.watch(cartControllerProvider);
    return Column(
      children: <Widget>[
        Text('Carrinho'),
        Expanded(
          child: Column(
            children: <Widget>[
              if (cartState.addedItems.isEmpty)
                Text('Seu carrinho está vazio')
              else ...[
                Text('Seus itens no carrinho:'),
                Expanded(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: cartState.addedItems.length,
                    itemBuilder: (context, index) {
                      final item = cartState.addedItems[index];
                      return ListTile(
                        title: Text(item.name),
                        subtitle: Text('\$${item.price}'),
                        trailing: IconButton(
                          icon: Icon(Icons.remove_shopping_cart),
                          onPressed: () {
                            ref.read(cartControllerProvider.notifier).removeItemFromCart(item);
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${item.name} removido do carrinho')));
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
