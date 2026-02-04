import '../models/product_model.dart';
import '../mock/mock_products.dart';

abstract class CatalogueRepository {
  Future<List<Product>> getItems({String? query, ItemType? type});
  Future<void> deleteItem(String id);
  Future<void> addItem(Product item);
  Future<void> updateItem(String id, Product item);
}

class MockCatalogueRepository implements CatalogueRepository {
  final List<Product> _items = [...MockCatalogue.all];

  @override
  Future<List<Product>> getItems({String? query, ItemType? type}) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return _items.where((item) {
      if (type != null && item.type != type) return false;
      if (query != null && query.isNotEmpty) {
        return item.name.toLowerCase().contains(query.toLowerCase());
      }
      return true;
    }).toList();
  }

  @override
  Future<void> deleteItem(String id) async {
    await Future.delayed(const Duration(milliseconds: 400));
    _items.removeWhere((item) => item.id == id);
  }

  @override
  Future<void> addItem(Product item) async {
    await Future.delayed(const Duration(milliseconds: 600));
    _items.add(item);
  }

  @override
  Future<void> updateItem(String id, Product item) async {
    await Future.delayed(const Duration(milliseconds: 600));
    final index = _items.indexWhere((e) => e.id == id);
    if (index != -1) {
      _items[index] = item;
    }
  }
}
