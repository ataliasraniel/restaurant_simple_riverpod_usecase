import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_simple_riverpod_usecase/features/cart/cart_screen.dart';
import 'package:restaurant_simple_riverpod_usecase/features/home/home_controller_async.dart';
import 'package:restaurant_simple_riverpod_usecase/features/home/home_controller_sync.dart';

import '../cart/cart_controller.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeControllerProvider);
    final controller = ref.read(homeControllerProvider.notifier);
    final cartState = ref.watch(cartControllerProvider);
    final cartController = ref.read(cartControllerProvider.notifier);
    final homeAsyncState = ref.watch(homeControllerAsyncProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Home Screen')),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: state.currentPageIndex,
        onTap: (index) {
          controller.setCurrentPageIndex(index);
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Badge(label: Text(cartState.addedItems.length.toString()), child: Icon(Icons.shopping_cart)),
            label: 'Cart',
          ),
        ],
      ),
      body: IndexedStack(
        index: state.currentPageIndex,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text('Categoria: '),
                    DropdownButton<String>(
                      value: state.selectedCategory,
                      items: state.categories.map((category) => DropdownMenuItem(value: category, child: Text(category))).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          controller.addCategory(value);
                        }
                      },
                    ),
                  ],
                ),
                homeAsyncState.when(
                  data: (data) {
                    return Text('Dados carregados com sucesso!');
                  },
                  error: (err, stack) => Column(children: <Widget>[Text('Erro ao carregar dados: $err')]),
                  loading: () => CircularProgressIndicator(),
                ),
                Expanded(
                  child: ListView.builder(
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(controller.availableItems[index].name),
                        subtitle: Text('\$${controller.availableItems[index].price}'),

                        trailing: IconButton(
                          icon: Icon(Icons.add_shopping_cart),
                          onPressed: () {
                            cartController.addItemToCart(controller.availableItems[index]);
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${controller.availableItems[index].name} added to cart')));
                          },
                        ),
                      );
                    },

                    itemCount: controller.availableItems.length,
                  ),
                ),
              ],
            ),
          ),
          CartScreen(),
        ],
      ),
    );
  }
}
