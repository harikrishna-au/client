import '../models/client_model.dart';
import '../models/user_model.dart'; // Address

class MockClients {
  static final List<Client> data = [
    Client(
      id: 'cli_001',
      name: 'Amit Patel',
      type: 'individual',
      phone: '+91 98123 45678',
      email: 'amit.patel@gmail.com',
      address: Address(
        line1: 'Flat 302, Shanti Apartments',
        line2: 'Andheri West',
        city: 'Mumbai',
        state: 'Maharashtra',
        stateCode: '27',
        pincode: '400058',
      ),
      totalOrders: 12,
      totalSpent: 45680,
      outstandingAmount: 0,
      lastOrderDate: DateTime(2024, 10, 24, 14, 30),
      tags: ['regular', 'electronics'],
    ),
    Client(
      id: 'cli_002',
      name: 'Priya Singh',
      type: 'individual',
      phone: '+91 99887 76655',
      totalOrders: 3,
      totalSpent: 12500,
      outstandingAmount: 500,
      lastOrderDate: DateTime(2024, 10, 20, 11, 00),
      tags: ['new'],
    ),
    Client(
      id: 'cli_003',
      name: 'Tech Solutions Ltd',
      businessName: 'Tech Solutions',
      type: 'business',
      phone: '+91 22 4567 8900',
      email: 'contact@techsolutions.in',
      gstin: '27AAACT1234L1Z5',
      address: Address(
        line1: 'Office 101, Tech Park',
        city: 'Pune',
        state: 'Maharashtra',
        stateCode: '27',
        pincode: '411057',
      ),
      totalOrders: 5,
      totalSpent: 150000,
      outstandingAmount: 25000,
      lastOrderDate: DateTime(2024, 10, 22),
    ),
  ];
}
