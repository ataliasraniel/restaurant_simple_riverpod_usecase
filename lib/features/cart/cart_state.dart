import 'package:restaurant_simple_riverpod_usecase/shared/models/item_model.dart';

class CartState {
  final List<ItemModel> addedItems;

  CartState({this.addedItems = const []});

  CartState copyWith({List<ItemModel>? addedItems}) {
    return CartState(addedItems: addedItems ?? this.addedItems);
  }
}
