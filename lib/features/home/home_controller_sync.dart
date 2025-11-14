import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_simple_riverpod_usecase/features/home/home_repository.dart';
import 'package:restaurant_simple_riverpod_usecase/features/home/home_state.dart';
import 'package:restaurant_simple_riverpod_usecase/shared/models/item_model.dart';

final homeControllerProvider = NotifierProvider<HomeController, HomeState>(() => HomeController());

class HomeController extends Notifier<HomeState> {
  final List<ItemModel> _availableItems = [ItemModel(id: '1', name: 'Burger', price: 5.99), ItemModel(id: '2', name: 'Pizza', price: 8.99), ItemModel(id: '3', name: 'Pasta', price: 7.49)];
  List<ItemModel> get availableItems => _availableItems;

  int get currentPageIndex {
    return state.currentPageIndex;
  }

  void setCurrentPageIndex(int index) {
    state = state.copyWith(currentPageIndex: index);
  }

  void addCategory(String category) {
    state = state.copyWith(selectedCategory: category);
  }

  @override
  HomeState build() {
    return HomeState();
  }
}
