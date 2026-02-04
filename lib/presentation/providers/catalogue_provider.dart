import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/product_model.dart';
import 'repository_providers.dart';

class CatalogueState {
  final bool isLoading;
  final List<Product> items;
  final ItemType? filterType; // null = all
  final String? searchQuery;

  CatalogueState({
    this.isLoading = false,
    this.items = const [],
    this.filterType,
    this.searchQuery,
  });

  CatalogueState copyWith({
    bool? isLoading,
    List<Product>? items,
    ItemType? filterType,
    String? searchQuery,
    // Add forceNull support if needed for advanced cases, but basic copyWith is fine for now
  }) {
    return CatalogueState(
      isLoading: isLoading ?? this.isLoading,
      items: items ?? this.items,
      filterType: filterType ?? this.filterType,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

class CatalogueController extends StateNotifier<CatalogueState> {
  final Ref ref;

  CatalogueController(this.ref) : super(CatalogueState()) {
    fetchItems();
  }

  Future<void> fetchItems() async {
    state = state.copyWith(isLoading: true);
    try {
      final repo = ref.read(catalogueRepositoryProvider);
      final items = await repo.getItems(
        query: state.searchQuery,
        type: state.filterType,
      );
      state = state.copyWith(isLoading: false, items: items);
    } catch (e) {
      state = state.copyWith(isLoading: false);
      // Handle error accordingly
    }
  }

  void setFilter(ItemType? type) {
    if (state.filterType == type) return;
    // We update state blindly first to UI responsiveness, then fetch
    // Note: If we want optimistic updates we'd filter local list,
    // but for simplicity we re-fetch from repo which mocks delay
    state = CatalogueState(
        isLoading: true,
        items: [], // Clear or keep old based on preference. Clearing shows loading.
        filterType: type,
        searchQuery: state.searchQuery);
    fetchItems();
  }

  void search(String query) {
    state = state.copyWith(searchQuery: query);
    // Debounce would be implemented here in real app
    fetchItems();
  }

  Future<void> deleteItem(String id) async {
    // Optimistic delete
    final previousItems = state.items;
    state =
        state.copyWith(items: previousItems.where((i) => i.id != id).toList());

    try {
      await ref.read(catalogueRepositoryProvider).deleteItem(id);
    } catch (e) {
      // Revert
      state = state.copyWith(items: previousItems);
    }
  }
}

final catalogueProvider =
    StateNotifierProvider<CatalogueController, CatalogueState>((ref) {
  return CatalogueController(ref);
});
