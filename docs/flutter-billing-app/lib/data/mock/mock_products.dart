/// Mock Products Data for BillKaro App
/// Location: lib/data/mock/mock_products.dart
///
/// Backend API Contract:
/// GET /catalogue/products
/// Query: ?search=string&category=string&page=1&limit=20
/// Response: { "success": bool, "data": List<Product>, "pagination": {...} }
///
/// GET /catalogue/products/:id
/// Response: { "success": bool, "data": Product }
///
/// POST /catalogue/products
/// Request: Product (without id, createdAt)
/// Response: { "success": bool, "data": Product }
///
/// PUT /catalogue/products/:id
/// Request: Partial<Product>
/// Response: { "success": bool, "data": Product }
///
/// DELETE /catalogue/products/:id
/// Response: { "success": bool, "message": string }

class MockProducts {
  static const List<Map<String, dynamic>> products = [
    {
      "id": "prd_001",
      "type": "PRODUCT",
      "name": "Samsung Galaxy M34 5G",
      "description": "6GB RAM, 128GB Storage, 6000mAh Battery, 50MP Camera",
      "category": "Mobile",
      "categoryIcon": "smartphone",
      "price": 18499,
      "mrp": 21999,
      "costPrice": 16200,
      "stock": 12,
      "lowStockThreshold": 5,
      "unit": "piece",
      "sku": "SAM-M34-5G-6128",
      "barcode": "8901234567890",
      "hsnCode": "8517",
      "taxRate": 18,
      "brand": "Samsung",
      "isActive": true,
      "images": [],
      "variants": [],
      "createdAt": "2024-01-10T10:00:00.000Z",
      "updatedAt": "2024-10-20T14:30:00.000Z"
    },
    {
      "id": "prd_002",
      "type": "PRODUCT",
      "name": "boAt Airdopes 141",
      "description": "Bluetooth Truly Wireless Earbuds with 42H Playtime, Beast Mode",
      "category": "Accessories",
      "categoryIcon": "headphones",
      "price": 1299,
      "mrp": 2990,
      "costPrice": 850,
      "stock": 45,
      "lowStockThreshold": 10,
      "unit": "piece",
      "sku": "BOAT-AD141-BLK",
      "barcode": "8901234567891",
      "hsnCode": "8518",
      "taxRate": 18,
      "brand": "boAt",
      "isActive": true,
      "images": [],
      "variants": [
        {"color": "Black", "stock": 25},
        {"color": "White", "stock": 12},
        {"color": "Blue", "stock": 8}
      ],
      "createdAt": "2024-02-15T11:00:00.000Z",
      "updatedAt": "2024-10-22T09:15:00.000Z"
    },
    {
      "id": "prd_003",
      "type": "PRODUCT",
      "name": "Apple iPhone 15 Charger 20W",
      "description": "Original USB-C Power Adapter with Fast Charging",
      "category": "Accessories",
      "categoryIcon": "battery_charging_full",
      "price": 1999,
      "mrp": 2500,
      "costPrice": 1650,
      "stock": 28,
      "lowStockThreshold": 8,
      "unit": "piece",
      "sku": "APL-CHG-20W",
      "barcode": "8901234567892",
      "hsnCode": "8504",
      "taxRate": 18,
      "brand": "Apple",
      "isActive": true,
      "images": [],
      "variants": [],
      "createdAt": "2024-03-01T09:00:00.000Z",
      "updatedAt": "2024-10-21T16:00:00.000Z"
    },
    {
      "id": "prd_004",
      "type": "PRODUCT",
      "name": "Tempered Glass (Universal)",
      "description": "9H Hardness, Anti-Scratch Screen Protector",
      "category": "Accessories",
      "categoryIcon": "screen_lock_portrait",
      "price": 149,
      "mrp": 299,
      "costPrice": 45,
      "stock": 150,
      "lowStockThreshold": 30,
      "unit": "piece",
      "sku": "TG-UNI-001",
      "barcode": "8901234567893",
      "hsnCode": "7007",
      "taxRate": 18,
      "brand": "Generic",
      "isActive": true,
      "images": [],
      "variants": [],
      "createdAt": "2024-01-05T10:00:00.000Z",
      "updatedAt": "2024-10-24T10:00:00.000Z"
    },
    {
      "id": "prd_005",
      "type": "PRODUCT",
      "name": "Realme Buds Air 5 Pro",
      "description": "LDAC, 50dB ANC, 360 Spatial Audio, 40H Playtime",
      "category": "Accessories",
      "categoryIcon": "headphones",
      "price": 4999,
      "mrp": 5999,
      "costPrice": 4200,
      "stock": 18,
      "lowStockThreshold": 5,
      "unit": "piece",
      "sku": "RLM-BA5P-WHT",
      "barcode": "8901234567894",
      "hsnCode": "8518",
      "taxRate": 18,
      "brand": "Realme",
      "isActive": true,
      "images": [],
      "variants": [
        {"color": "Astral White", "stock": 10},
        {"color": "Horizon Blue", "stock": 8}
      ],
      "createdAt": "2024-04-20T11:00:00.000Z",
      "updatedAt": "2024-10-19T14:30:00.000Z"
    },
    {
      "id": "prd_006",
      "type": "PRODUCT",
      "name": "USB Type-C Cable (1m)",
      "description": "Fast Charging & Data Sync, Braided Nylon, 3A Output",
      "category": "Accessories",
      "categoryIcon": "cable",
      "price": 199,
      "mrp": 399,
      "costPrice": 65,
      "stock": 200,
      "lowStockThreshold": 50,
      "unit": "piece",
      "sku": "CBL-TYPEC-1M",
      "barcode": "8901234567895",
      "hsnCode": "8544",
      "taxRate": 18,
      "brand": "Generic",
      "isActive": true,
      "images": [],
      "variants": [],
      "createdAt": "2024-01-01T09:00:00.000Z",
      "updatedAt": "2024-10-24T11:00:00.000Z"
    },
    {
      "id": "prd_007",
      "type": "PRODUCT",
      "name": "Samsung 25W Fast Charger",
      "description": "Original Travel Adapter with USB Type-C Cable",
      "category": "Accessories",
      "categoryIcon": "battery_charging_full",
      "price": 1499,
      "mrp": 2099,
      "costPrice": 1100,
      "stock": 35,
      "lowStockThreshold": 10,
      "unit": "piece",
      "sku": "SAM-CHG-25W",
      "barcode": "8901234567896",
      "hsnCode": "8504",
      "taxRate": 18,
      "brand": "Samsung",
      "isActive": true,
      "images": [],
      "variants": [],
      "createdAt": "2024-02-10T10:00:00.000Z",
      "updatedAt": "2024-10-23T15:00:00.000Z"
    },
    {
      "id": "prd_008",
      "type": "PRODUCT",
      "name": "Mobile Back Cover (Soft TPU)",
      "description": "Transparent, Shockproof, Slim Fit Case",
      "category": "Accessories",
      "categoryIcon": "smartphone",
      "price": 99,
      "mrp": 199,
      "costPrice": 25,
      "stock": 300,
      "lowStockThreshold": 50,
      "unit": "piece",
      "sku": "CVR-TPU-UNI",
      "barcode": "8901234567897",
      "hsnCode": "3926",
      "taxRate": 18,
      "brand": "Generic",
      "isActive": true,
      "images": [],
      "variants": [],
      "createdAt": "2024-01-01T09:00:00.000Z",
      "updatedAt": "2024-10-24T09:00:00.000Z"
    },
    {
      "id": "prd_009",
      "type": "PRODUCT",
      "name": "OnePlus Nord CE 3 Lite 5G",
      "description": "8GB RAM, 128GB, 108MP Camera, 5000mAh Battery",
      "category": "Mobile",
      "categoryIcon": "smartphone",
      "price": 17999,
      "mrp": 19999,
      "costPrice": 15800,
      "stock": 8,
      "lowStockThreshold": 3,
      "unit": "piece",
      "sku": "OP-NCE3L-8128",
      "barcode": "8901234567898",
      "hsnCode": "8517",
      "taxRate": 18,
      "brand": "OnePlus",
      "isActive": true,
      "images": [],
      "variants": [
        {"color": "Chromatic Gray", "stock": 5},
        {"color": "Pastel Lime", "stock": 3}
      ],
      "createdAt": "2024-03-15T10:00:00.000Z",
      "updatedAt": "2024-10-18T12:00:00.000Z"
    },
    {
      "id": "prd_010",
      "type": "PRODUCT",
      "name": "Noise ColorFit Pro 4",
      "description": "1.72\" AMOLED Display, Bluetooth Calling, SpO2, IP68",
      "category": "Accessories",
      "categoryIcon": "watch",
      "price": 3999,
      "mrp": 5999,
      "costPrice": 3200,
      "stock": 22,
      "lowStockThreshold": 5,
      "unit": "piece",
      "sku": "NOISE-CFP4-BLK",
      "barcode": "8901234567899",
      "hsnCode": "9102",
      "taxRate": 18,
      "brand": "Noise",
      "isActive": true,
      "images": [],
      "variants": [
        {"color": "Jet Black", "stock": 12},
        {"color": "Rose Pink", "stock": 6},
        {"color": "Silver Grey", "stock": 4}
      ],
      "createdAt": "2024-05-01T11:00:00.000Z",
      "updatedAt": "2024-10-22T14:00:00.000Z"
    },
    {
      "id": "prd_011",
      "type": "PRODUCT",
      "name": "Power Bank 10000mAh",
      "description": "Dual USB Output, LED Indicator, Fast Charging Support",
      "category": "Accessories",
      "categoryIcon": "battery_full",
      "price": 799,
      "mrp": 1499,
      "costPrice": 480,
      "stock": 40,
      "lowStockThreshold": 10,
      "unit": "piece",
      "sku": "PB-10K-BLK",
      "barcode": "8901234567900",
      "hsnCode": "8507",
      "taxRate": 18,
      "brand": "Generic",
      "isActive": true,
      "images": [],
      "variants": [],
      "createdAt": "2024-02-20T09:00:00.000Z",
      "updatedAt": "2024-10-21T10:00:00.000Z"
    },
    {
      "id": "prd_012",
      "type": "PRODUCT",
      "name": "MI 33W SonicCharge 2.0",
      "description": "Original Xiaomi Charger with USB Type-A to Type-C Cable",
      "category": "Accessories",
      "categoryIcon": "battery_charging_full",
      "price": 999,
      "mrp": 1499,
      "costPrice": 720,
      "stock": 25,
      "lowStockThreshold": 8,
      "unit": "piece",
      "sku": "MI-CHG-33W",
      "barcode": "8901234567901",
      "hsnCode": "8504",
      "taxRate": 18,
      "brand": "Xiaomi",
      "isActive": true,
      "images": [],
      "variants": [],
      "createdAt": "2024-04-10T10:00:00.000Z",
      "updatedAt": "2024-10-20T15:30:00.000Z"
    }
  ];

  /// Product categories with icons (for Flutter IconData mapping)
  static const List<Map<String, String>> categories = [
    {"name": "Electronics", "icon": "devices"},
    {"name": "Mobile", "icon": "smartphone"},
    {"name": "Accessories", "icon": "headphones"},
    {"name": "Appliances", "icon": "kitchen"},
    {"name": "Computer", "icon": "computer"},
    {"name": "Clothing", "icon": "checkroom"},
    {"name": "Grocery", "icon": "shopping_basket"},
    {"name": "Medicine", "icon": "medication"},
    {"name": "Hardware", "icon": "hardware"},
    {"name": "Other", "icon": "category"},
  ];

  /// Tax rates applicable in India (GST slabs)
  static const List<Map<String, dynamic>> taxRates = [
    {"rate": 0, "label": "0% (Exempt)"},
    {"rate": 5, "label": "5% GST"},
    {"rate": 12, "label": "12% GST"},
    {"rate": 18, "label": "18% GST"},
    {"rate": 28, "label": "28% GST"},
  ];

  /// Units for products
  static const List<String> productUnits = [
    "piece",
    "kg",
    "gram",
    "liter",
    "ml",
    "meter",
    "box",
    "pack",
    "dozen",
    "set",
  ];

  /// Get low stock products
  static List<Map<String, dynamic>> get lowStockProducts {
    return products.where((p) => 
      (p["stock"] as int) <= (p["lowStockThreshold"] as int)
    ).toList();
  }

  /// Get products by category
  static List<Map<String, dynamic>> getByCategory(String category) {
    if (category.toLowerCase() == "all") return products;
    return products.where((p) => 
      (p["category"] as String).toLowerCase() == category.toLowerCase()
    ).toList();
  }
}
