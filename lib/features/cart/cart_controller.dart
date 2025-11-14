import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_simple_riverpod_usecase/shared/models/item_model.dart';

import 'cart_state.dart';

final cartControllerProvider = NotifierProvider<CartController, CartState>(() => CartController());

class CartController extends Notifier<CartState> {
  @override
  CartState build() {
    return CartState();
  }

  void addItemToCart(ItemModel item) {
    state = state.copyWith(addedItems: [...state.addedItems, item]);
  }

  void removeItemFromCart(ItemModel item) {
    final updatedItems = List<ItemModel>.from(state.addedItems);
    updatedItems.remove(item);
    state = state.copyWith(addedItems: updatedItems);
  }
}
