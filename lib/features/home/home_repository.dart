import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_simple_riverpod_usecase/shared/models/item_model.dart';

final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  return HomeRepository();
});

class HomeRepository {
  Future<List<ItemModel>> fetchFavoriteItems() async {
    print('Fetching favorite items from repository...');
    await Future.delayed(const Duration(seconds: 2));
    final mockedData = [
      {"id": "1", "name": "Burger", "price": 5.99},
      {"id": "2", "name": "Pizza", "price": 8.99},
    ];
    return mockedData.map((item) => ItemModel.fromJson(item)).toList();
  }
}
