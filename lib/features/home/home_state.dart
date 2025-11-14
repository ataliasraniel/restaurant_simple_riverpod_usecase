class HomeState {
  final String selectedCategory;
  final int currentPageIndex;
  final List<String> categories;
  HomeState({this.selectedCategory = 'All', this.currentPageIndex = 0, this.categories = const ['All', 'Fast Food', 'Italian', 'Desserts']});

  HomeState copyWith({String? selectedCategory, int? currentPageIndex, List<String>? categories}) {
    return HomeState(selectedCategory: selectedCategory ?? this.selectedCategory, currentPageIndex: currentPageIndex ?? this.currentPageIndex, categories: categories ?? this.categories);
  }
}
