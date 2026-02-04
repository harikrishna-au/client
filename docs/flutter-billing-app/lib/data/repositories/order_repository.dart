/// Repository Pattern Example for BillKaro
/// Location: lib/data/repositories/order_repository.dart
///
/// This demonstrates the backend-ready architecture:
/// 1. Abstract repository defines the contract
/// 2. MockOrderRepository uses local mock data
/// 3. ApiOrderRepository (future) will use real API
/// 4. Dependency injection swaps implementations easily

import 'dart:async';

// ==================== MODELS ====================

/// Order model (simplified for example)
/// In production, use json_serializable or freezed
class Order {
  final String id;
  final String invoiceNumber;
  final DateTime orderDate;
  final String clientId;
  final String clientName;
  final List<OrderItem> items;
  final double subtotal;
  final double discount;
  final double cgst;
  final double sgst;
  final double igst;
  final double grandTotal;
  final double amountPaid;
  final double amountDue;
  final String paymentMethod;
  final String status;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  Order({
    required this.id,
    required this.invoiceNumber,
    required this.orderDate,
    required this.clientId,
    required this.clientName,
    required this.items,
    required this.subtotal,
    required this.discount,
    required this.cgst,
    required this.sgst,
    required this.igst,
    required this.grandTotal,
    required this.amountPaid,
    required this.amountDue,
    required this.paymentMethod,
    required this.status,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Create from JSON (API response)
  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as String,
      invoiceNumber: json['invoiceNumber'] as String,
      orderDate: DateTime.parse(json['orderDate'] as String),
      clientId: json['client']['id'] as String,
      clientName: json['client']['name'] as String,
      items: (json['items'] as List)
          .map((item) => OrderItem.fromJson(item as Map<String, dynamic>))
          .toList(),
      subtotal: (json['subtotal'] as num).toDouble(),
      discount: (json['discountAmount'] as num).toDouble(),
      cgst: (json['cgst'] as num).toDouble(),
      sgst: (json['sgst'] as num).toDouble(),
      igst: (json['igst'] as num).toDouble(),
      grandTotal: (json['grandTotal'] as num).toDouble(),
      amountPaid: (json['amountPaid'] as num).toDouble(),
      amountDue: (json['amountDue'] as num).toDouble(),
      paymentMethod: json['paymentMethod'] as String,
      status: json['status'] as String,
      notes: json['notes'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  /// Convert to JSON (API request)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'invoiceNumber': invoiceNumber,
      'orderDate': orderDate.toIso8601String(),
      'clientId': clientId,
      'items': items.map((item) => item.toJson()).toList(),
      'subtotal': subtotal,
      'discountAmount': discount,
      'cgst': cgst,
      'sgst': sgst,
      'igst': igst,
      'grandTotal': grandTotal,
      'amountPaid': amountPaid,
      'amountDue': amountDue,
      'paymentMethod': paymentMethod,
      'status': status,
      'notes': notes,
    };
  }
}

class OrderItem {
  final String id;
  final String type; // PRODUCT or SERVICE
  final String name;
  final int quantity;
  final double price;
  final double discount;
  final int taxRate;
  final double subtotal;
  final double taxAmount;
  final double total;

  OrderItem({
    required this.id,
    required this.type,
    required this.name,
    required this.quantity,
    required this.price,
    required this.discount,
    required this.taxRate,
    required this.subtotal,
    required this.taxAmount,
    required this.total,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id'] as String,
      type: json['type'] as String,
      name: json['name'] as String,
      quantity: json['quantity'] as int,
      price: (json['price'] as num).toDouble(),
      discount: (json['discount'] as num).toDouble(),
      taxRate: json['taxRate'] as int,
      subtotal: (json['subtotal'] as num).toDouble(),
      taxAmount: (json['taxAmount'] as num).toDouble(),
      total: (json['total'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'name': name,
      'quantity': quantity,
      'price': price,
      'discount': discount,
      'taxRate': taxRate,
      'subtotal': subtotal,
      'taxAmount': taxAmount,
      'total': total,
    };
  }
}

// ==================== FILTER ENUM ====================

enum OrderFilter {
  all,
  paid,
  pending,
  partial,
  unpaid,
  cash,
  upi,
  card,
}

// ==================== RESULT TYPE ====================

/// Generic result type for handling success/error
class Result<T> {
  final T? data;
  final String? error;
  final bool isSuccess;

  Result.success(this.data)
      : error = null,
        isSuccess = true;

  Result.failure(this.error)
      : data = null,
        isSuccess = false;
}

// ==================== ABSTRACT REPOSITORY ====================

/// Abstract repository defining the contract
/// Backend developer will implement ApiOrderRepository following this interface
abstract class OrderRepository {
  /// Get all orders with optional filter
  /// API: GET /orders?status=all|paid|pending&payment_method=all|cash|upi
  Future<Result<List<Order>>> getOrders({OrderFilter filter = OrderFilter.all});

  /// Get single order by ID
  /// API: GET /orders/:id
  Future<Result<Order>> getOrderById(String id);

  /// Create new order
  /// API: POST /orders
  Future<Result<Order>> createOrder(Order order);

  /// Update existing order
  /// API: PUT /orders/:id
  Future<Result<Order>> updateOrder(String id, Order order);

  /// Update order status
  /// API: PUT /orders/:id/status
  Future<Result<Order>> updateOrderStatus(String id, String status,
      {String? paymentMethod});

  /// Delete order
  /// API: DELETE /orders/:id
  Future<Result<bool>> deleteOrder(String id);

  /// Search orders
  /// API: GET /orders/search?q=query
  Future<Result<List<Order>>> searchOrders(String query);
}

// ==================== MOCK IMPLEMENTATION ====================

/// Mock implementation using local data
/// Used during development and for offline mode
class MockOrderRepository implements OrderRepository {
  // Simulated network delay
  final Duration _delay = const Duration(milliseconds: 500);

  // Import mock data from mock_orders.dart
  // For this example, we'll use inline data
  // final List<Map<String, dynamic>> _mockData = [
  //   // ... mock data would be imported from mock_orders.dart
  // ];

  @override
  Future<Result<List<Order>>> getOrders(
      {OrderFilter filter = OrderFilter.all}) async {
    await Future.delayed(_delay);

    try {
      // In real implementation, import from MockOrders.orders
      // For now, return empty list as example
      return Result.success([]);
    } catch (e) {
      return Result.failure('Failed to fetch orders: $e');
    }
  }

  @override
  Future<Result<Order>> getOrderById(String id) async {
    await Future.delayed(_delay);

    try {
      // Find order in mock data
      // final orderData = _mockData.firstWhere((o) => o['id'] == id);
      // return Result.success(Order.fromJson(orderData));
      return Result.failure('Order not found');
    } catch (e) {
      return Result.failure('Failed to fetch order: $e');
    }
  }

  @override
  Future<Result<Order>> createOrder(Order order) async {
    await Future.delayed(_delay);

    try {
      // Simulate creating order
      // In mock, just return the same order with generated ID
      return Result.success(order);
    } catch (e) {
      return Result.failure('Failed to create order: $e');
    }
  }

  @override
  Future<Result<Order>> updateOrder(String id, Order order) async {
    await Future.delayed(_delay);

    try {
      return Result.success(order);
    } catch (e) {
      return Result.failure('Failed to update order: $e');
    }
  }

  @override
  Future<Result<Order>> updateOrderStatus(String id, String status,
      {String? paymentMethod}) async {
    await Future.delayed(_delay);

    try {
      // Find and update order status
      return Result.failure('Order not found');
    } catch (e) {
      return Result.failure('Failed to update status: $e');
    }
  }

  @override
  Future<Result<bool>> deleteOrder(String id) async {
    await Future.delayed(_delay);

    try {
      return Result.success(true);
    } catch (e) {
      return Result.failure('Failed to delete order: $e');
    }
  }

  @override
  Future<Result<List<Order>>> searchOrders(String query) async {
    await Future.delayed(_delay);

    try {
      // Filter mock data by query
      return Result.success([]);
    } catch (e) {
      return Result.failure('Failed to search orders: $e');
    }
  }
}

// ==================== API IMPLEMENTATION (FUTURE) ====================

/// API implementation - to be completed when backend is ready
/// This is a stub showing expected structure
class ApiOrderRepository implements OrderRepository {
  // final Dio _dio;
  // final String _baseUrl;

  // ApiOrderRepository(this._dio, this._baseUrl);

  @override
  Future<Result<List<Order>>> getOrders(
      {OrderFilter filter = OrderFilter.all}) async {
    // TODO: Implement when backend is ready
    // try {
    //   final response = await _dio.get(
    //     '$_baseUrl/orders',
    //     queryParameters: {'filter': filter.name},
    //   );
    //   final orders = (response.data['data'] as List)
    //       .map((json) => Order.fromJson(json))
    //       .toList();
    //   return Result.success(orders);
    // } on DioException catch (e) {
    //   return Result.failure(e.message ?? 'Network error');
    // }
    throw UnimplementedError('API not connected');
  }

  @override
  Future<Result<Order>> getOrderById(String id) async {
    throw UnimplementedError('API not connected');
  }

  @override
  Future<Result<Order>> createOrder(Order order) async {
    throw UnimplementedError('API not connected');
  }

  @override
  Future<Result<Order>> updateOrder(String id, Order order) async {
    throw UnimplementedError('API not connected');
  }

  @override
  Future<Result<Order>> updateOrderStatus(String id, String status,
      {String? paymentMethod}) async {
    throw UnimplementedError('API not connected');
  }

  @override
  Future<Result<bool>> deleteOrder(String id) async {
    throw UnimplementedError('API not connected');
  }

  @override
  Future<Result<List<Order>>> searchOrders(String query) async {
    throw UnimplementedError('API not connected');
  }
}

// ==================== DEPENDENCY INJECTION ====================

/// Provider for repository (using Riverpod style)
/// Switch between Mock and API by changing this single line
/// 
/// Usage with Riverpod:
/// final orderRepositoryProvider = Provider<OrderRepository>((ref) {
///   // For development/MVP:
///   return MockOrderRepository();
///   
///   // When backend is ready:
///   // final dio = ref.read(dioProvider);
///   // return ApiOrderRepository(dio, AppConstants.baseUrl);
/// });
