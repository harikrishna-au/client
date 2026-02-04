import '../models/order_model.dart';
import '../mock/mock_orders.dart';

abstract class OrderRepository {
  Future<List<Order>> getOrders({String? query, OrderStatus? status});
  Future<Order> createOrder(Order order);
  Future<void> updateOrderStatus(String id, OrderStatus status);
}

class MockOrderRepository implements OrderRepository {
  final List<Order> _orders = [...MockOrders.data];

  @override
  Future<List<Order>> getOrders({String? query, OrderStatus? status}) async {
    await Future.delayed(const Duration(milliseconds: 700));
    return _orders.where((order) {
      if (status != null && order.status != status) return false;
      if (query != null && query.isNotEmpty) {
        return order.id.toLowerCase().contains(query.toLowerCase()) ||
            order.client.name.toLowerCase().contains(query.toLowerCase());
      }
      return true;
    }).toList();
  }

  @override
  Future<Order> createOrder(Order order) async {
    await Future.delayed(const Duration(seconds: 1));
    _orders.insert(0, order);
    return order;
  }

  @override
  Future<void> updateOrderStatus(String id, OrderStatus status) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // In a real mock we would clone and update
  }
}
