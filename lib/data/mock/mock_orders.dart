// import '../models/client_model.dart';
import '../models/order_model.dart';
import '../models/product_model.dart';

class MockOrders {
  static final List<Order> data = [
    Order(
      id: 'ord_001',
      invoiceNumber: 'SE/24-25/1024',
      orderDate: DateTime(2024, 10, 24, 14, 30),
      client: ClientSummary(
        id: 'cli_001',
        name: 'Amit Patel',
        phone: '+91 98123 45678',
      ),
      items: [
        OrderItem(
          id: 'prd_002',
          type: ItemType.PRODUCT,
          name: 'USB-C Cable',
          quantity: 2,
          price: 499,
          taxRate: 18,
          subtotal: 998,
          taxAmount: 179.64,
          total: 1177.64,
        ),
      ],
      subtotal: 998,
      discountAmount: 0,
      cgst: 89.82,
      sgst: 89.82,
      igst: 0,
      totalTax: 179.64,
      grandTotal: 1178, // Rounded
      roundOff: 0.36,
      amountPaid: 1178,
      paymentMethod: 'UPI',
      status: OrderStatus.PAID,
    ),
    Order(
      id: 'ord_002',
      invoiceNumber: 'SE/24-25/1025',
      orderDate: DateTime(2024, 10, 24, 16, 00),
      client: ClientSummary(
        id: 'cli_002',
        name: 'Priya Singh',
        phone: '+91 99887 76655',
      ),
      items: [
        OrderItem(
          id: 'srv_001',
          type: ItemType.SERVICE,
          name: 'Mobile Screen Replacement',
          quantity: 1,
          price: 2500,
          taxRate: 18,
          subtotal: 2500,
          taxAmount: 450,
          total: 2950,
        ),
      ],
      subtotal: 2500,
      grandTotal: 2950,
      totalTax: 450,
      cgst: 225,
      sgst: 225,
      amountPaid: 0,
      amountDue: 2950,
      paymentMethod: 'CASH',
      status: OrderStatus.UNPAID,
    ),
  ];
}
