import '../models/product_model.dart';

class MockCatalogue {
  static final List<Product> products = [
    Product(
      id: 'prd_001',
      type: ItemType.PRODUCT,
      name: 'Samsung Galaxy M34 5G',
      description: '6GB RAM, 128GB Storage, Prism Silver',
      category: 'Mobile',
      price: 18499,
      mrp: 21999,
      costPrice: 16200,
      stock: 12,
      lowStockThreshold: 5,
      unit: 'piece',
      sku: 'SAM-M34-5G-6128',
      hsnCode: '8517',
      taxRate: 18,
    ),
    Product(
      id: 'prd_002',
      type: ItemType.PRODUCT,
      name: 'USB-C Cable',
      category: 'Accessories',
      price: 499,
      mrp: 999,
      stock: 50,
      unit: 'piece',
      taxRate: 18,
    ),
    Product(
      id: 'prd_003',
      type: ItemType.PRODUCT,
      name: 'Wireless Mouse',
      category: 'Computer',
      price: 850,
      mrp: 1200,
      stock: 20,
      taxRate: 18,
    ),
  ];

  static final List<Product> services = [
    Product(
      id: 'srv_001',
      type: ItemType.SERVICE,
      name: 'Mobile Screen Replacement',
      description: 'Original display replacement with 6 months warranty',
      category: 'Repair',
      price: 2500,
      duration: '2-3 hours',
      // sacCode: '998714', mapped to hsnCode
      hsnCode: '998714',
      taxRate: 18,
    ),
    Product(
      id: 'srv_002',
      type: ItemType.SERVICE,
      name: 'Software Installation',
      category: 'Installation',
      price: 500,
      duration: '1 hour',
      taxRate: 18,
    ),
  ];

  static List<Product> get all => [...products, ...services];
}
