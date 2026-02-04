/// Mock Orders Data for BillKaro App
/// Location: lib/data/mock/mock_orders.dart
///
/// Backend API Contract:
/// GET /orders
/// Query: ?status=all|paid|pending|unpaid&payment_method=all|cash|upi|card&search=string&page=1&limit=20
/// Response: { "success": bool, "data": List<Order>, "pagination": {...} }
///
/// GET /orders/:id
/// Response: { "success": bool, "data": Order }
///
/// POST /orders
/// Request: Order (without id, invoiceNumber, createdAt)
/// Response: { "success": bool, "data": Order }
///
/// PUT /orders/:id
/// Request: Partial<Order>
/// Response: { "success": bool, "data": Order }
///
/// PUT /orders/:id/status
/// Request: { "status": string, "paymentMethod": string? }
/// Response: { "success": bool, "data": Order }
///
/// DELETE /orders/:id
/// Response: { "success": bool, "message": string }

class MockOrders {
  static const List<Map<String, dynamic>> orders = [
    {
      "id": "ord_001",
      "invoiceNumber": "SE/24-25/1024",
      "orderDate": "2024-10-24T14:30:00.000Z",
      "client": {
        "id": "cli_001",
        "name": "Amit Patel",
        "phone": "+91 98123 45678",
        "email": "amit.patel@gmail.com",
        "gstin": null,
        "address": "Flat 302, Shanti Apartments, Andheri West, Mumbai - 400058"
      },
      "items": [
        {
          "id": "prd_008",
          "type": "PRODUCT",
          "name": "Mobile Back Cover (Soft TPU)",
          "quantity": 2,
          "price": 99,
          "discount": 0,
          "taxRate": 18,
          "subtotal": 198,
          "taxAmount": 35.64,
          "total": 233.64
        },
        {
          "id": "srv_004",
          "type": "SERVICE",
          "name": "Screen Guard Installation",
          "quantity": 2,
          "price": 50,
          "discount": 0,
          "taxRate": 18,
          "subtotal": 100,
          "taxAmount": 18,
          "total": 118
        },
        {
          "id": "prd_004",
          "type": "PRODUCT",
          "name": "Tempered Glass (Universal)",
          "quantity": 2,
          "price": 149,
          "discount": 20,
          "taxRate": 18,
          "subtotal": 278,
          "taxAmount": 50.04,
          "total": 328.04
        }
      ],
      "subtotal": 576,
      "discountAmount": 20,
      "cgst": 51.84,
      "sgst": 51.84,
      "igst": 0,
      "totalTax": 103.68,
      "roundOff": 0.32,
      "grandTotal": 450,
      "amountPaid": 450,
      "amountDue": 0,
      "paymentMethod": "UPI",
      "paymentDetails": {
        "upiId": "amit@paytm",
        "transactionId": "PTM1234567890"
      },
      "status": "PAID",
      "notes": null,
      "createdAt": "2024-10-24T14:30:00.000Z",
      "updatedAt": "2024-10-24T14:35:00.000Z"
    },
    {
      "id": "ord_002",
      "invoiceNumber": "SE/24-25/1023",
      "orderDate": "2024-10-23T11:15:00.000Z",
      "client": {
        "id": "cli_002",
        "name": "Priya Sharma",
        "phone": "+91 87654 32109",
        "email": "priya.sharma@yahoo.com",
        "gstin": null,
        "address": "15, Sunder Nagar, Malad East, Mumbai - 400097"
      },
      "items": [
        {
          "id": "srv_001",
          "type": "SERVICE",
          "name": "Mobile Screen Replacement",
          "quantity": 1,
          "price": 2500,
          "discount": 0,
          "taxRate": 18,
          "subtotal": 2500,
          "taxAmount": 450,
          "total": 2950
        }
      ],
      "subtotal": 2500,
      "discountAmount": 0,
      "cgst": 225,
      "sgst": 225,
      "igst": 0,
      "totalTax": 450,
      "roundOff": 0,
      "grandTotal": 2950,
      "amountPaid": 1200,
      "amountDue": 1750,
      "paymentMethod": "CASH",
      "paymentDetails": null,
      "status": "PARTIAL",
      "notes": "Balance to be collected after repair",
      "createdAt": "2024-10-23T11:15:00.000Z",
      "updatedAt": "2024-10-23T11:20:00.000Z"
    },
    {
      "id": "ord_003",
      "invoiceNumber": "SE/24-25/1022",
      "orderDate": "2024-10-22T09:45:00.000Z",
      "client": {
        "id": "cli_006",
        "name": "Ananya Reddy",
        "businessName": "Reddy Enterprises",
        "phone": "+91 88776 65544",
        "email": "ananya@reddyenterprises.in",
        "gstin": "36AABCR5678H1Z3",
        "address": "Plot 23, HITEC City, Madhapur, Hyderabad - 500081"
      },
      "items": [
        {
          "id": "prd_001",
          "type": "PRODUCT",
          "name": "Samsung Galaxy M34 5G",
          "quantity": 5,
          "price": 18499,
          "discount": 2500,
          "taxRate": 18,
          "subtotal": 89995,
          "taxAmount": 16199.10,
          "total": 106194.10
        }
      ],
      "subtotal": 92495,
      "discountAmount": 2500,
      "cgst": 0,
      "sgst": 0,
      "igst": 16199.10, // Interstate supply (Maharashtra to Telangana)
      "totalTax": 16199.10,
      "roundOff": -0.10,
      "grandTotal": 106194,
      "amountPaid": 0,
      "amountDue": 106194,
      "paymentMethod": "CREDIT",
      "paymentDetails": {
        "creditDays": 15,
        "dueDate": "2024-11-06T09:45:00.000Z"
      },
      "status": "PENDING",
      "notes": "Net 15 payment terms as agreed",
      "createdAt": "2024-10-22T09:45:00.000Z",
      "updatedAt": "2024-10-22T09:50:00.000Z"
    },
    {
      "id": "ord_004",
      "invoiceNumber": "SE/24-25/1021",
      "orderDate": "2024-10-21T16:20:00.000Z",
      "client": {
        "id": "cli_004",
        "name": "Sunita Devi",
        "phone": "+91 91234 56789",
        "email": null,
        "gstin": null,
        "address": "House No. 45, Sector 15, Rohini, New Delhi - 110089"
      },
      "items": [
        {
          "id": "prd_006",
          "type": "PRODUCT",
          "name": "USB Type-C Cable (1m)",
          "quantity": 3,
          "price": 199,
          "discount": 0,
          "taxRate": 18,
          "subtotal": 597,
          "taxAmount": 107.46,
          "total": 704.46
        }
      ],
      "subtotal": 597,
      "discountAmount": 0,
      "cgst": 0,
      "sgst": 0,
      "igst": 107.46, // Interstate supply (Maharashtra to Delhi)
      "totalTax": 107.46,
      "roundOff": 0.54,
      "grandTotal": 755,
      "amountPaid": 755,
      "amountDue": 0,
      "paymentMethod": "UPI",
      "paymentDetails": {
        "upiId": "sunita@ybl",
        "transactionId": "YBL9876543210"
      },
      "status": "PAID",
      "notes": null,
      "createdAt": "2024-10-21T16:20:00.000Z",
      "updatedAt": "2024-10-21T16:25:00.000Z"
    },
    {
      "id": "ord_005",
      "invoiceNumber": "SE/24-25/1020",
      "orderDate": "2024-10-20T18:00:00.000Z",
      "client": {
        "id": "cli_003",
        "name": "Mohammed Farhan",
        "businessName": "Farhan Traders",
        "phone": "+91 80123 45678",
        "email": "farhan@farhantraders.in",
        "gstin": "27AABCF1234G1ZH",
        "address": "Shop 5, Crawford Market, CST Area, Mumbai - 400001"
      },
      "items": [
        {
          "id": "prd_002",
          "type": "PRODUCT",
          "name": "boAt Airdopes 141",
          "quantity": 10,
          "price": 1299,
          "discount": 990,
          "taxRate": 18,
          "subtotal": 12000,
          "taxAmount": 2160,
          "total": 14160
        },
        {
          "id": "prd_011",
          "type": "PRODUCT",
          "name": "Power Bank 10000mAh",
          "quantity": 5,
          "price": 799,
          "discount": 0,
          "taxRate": 18,
          "subtotal": 3995,
          "taxAmount": 719.10,
          "total": 4714.10
        }
      ],
      "subtotal": 16985,
      "discountAmount": 990,
      "cgst": 1439.55,
      "sgst": 1439.55,
      "igst": 0, // Intrastate supply (same state)
      "totalTax": 2879.10,
      "roundOff": -0.10,
      "grandTotal": 18874,
      "amountPaid": 15000,
      "amountDue": 3874,
      "paymentMethod": "CASH",
      "paymentDetails": null,
      "status": "PARTIAL",
      "notes": "Wholesale order, balance pending",
      "createdAt": "2024-10-20T18:00:00.000Z",
      "updatedAt": "2024-10-20T18:10:00.000Z"
    },
    {
      "id": "ord_006",
      "invoiceNumber": "SE/24-25/1019",
      "orderDate": "2024-10-19T10:45:00.000Z",
      "client": {
        "id": "cli_005",
        "name": "Vikram Singh",
        "phone": "+91 99001 23456",
        "email": "vikram.singh@outlook.com",
        "gstin": null,
        "address": "A-12, Green Park Extension, New Delhi - 110016"
      },
      "items": [
        {
          "id": "srv_005",
          "type": "SERVICE",
          "name": "Laptop Service (Basic)",
          "quantity": 1,
          "price": 999,
          "discount": 0,
          "taxRate": 18,
          "subtotal": 999,
          "taxAmount": 179.82,
          "total": 1178.82
        }
      ],
      "subtotal": 999,
      "discountAmount": 0,
      "cgst": 0,
      "sgst": 0,
      "igst": 179.82,
      "totalTax": 179.82,
      "roundOff": 0.18,
      "grandTotal": 1179,
      "amountPaid": 1179,
      "amountDue": 0,
      "paymentMethod": "CARD",
      "paymentDetails": {
        "cardType": "VISA",
        "last4Digits": "4532",
        "transactionId": "TXN1234567890"
      },
      "status": "PAID",
      "notes": null,
      "createdAt": "2024-10-19T10:45:00.000Z",
      "updatedAt": "2024-10-19T10:50:00.000Z"
    },
    {
      "id": "ord_007",
      "invoiceNumber": "SE/24-25/1018",
      "orderDate": "2024-10-18T15:20:00.000Z",
      "client": {
        "id": "cli_009",
        "name": "Neha Kapoor",
        "phone": "+91 70123 45678",
        "email": "neha.kapoor@icloud.com",
        "gstin": null,
        "address": "B-wing, Sea View Apartments, Bandra West, Mumbai - 400050"
      },
      "items": [
        {
          "id": "prd_010",
          "type": "PRODUCT",
          "name": "Noise ColorFit Pro 4",
          "quantity": 1,
          "price": 3999,
          "discount": 500,
          "taxRate": 18,
          "subtotal": 3499,
          "taxAmount": 629.82,
          "total": 4128.82
        },
        {
          "id": "srv_004",
          "type": "SERVICE",
          "name": "Screen Guard Installation",
          "quantity": 1,
          "price": 50,
          "discount": 0,
          "taxRate": 18,
          "subtotal": 50,
          "taxAmount": 9,
          "total": 59
        }
      ],
      "subtotal": 4049,
      "discountAmount": 500,
      "cgst": 319.41,
      "sgst": 319.41,
      "igst": 0,
      "totalTax": 638.82,
      "roundOff": 0.18,
      "grandTotal": 4188,
      "amountPaid": 4188,
      "amountDue": 0,
      "paymentMethod": "UPI",
      "paymentDetails": {
        "upiId": "neha@okicici",
        "transactionId": "ICICI0987654321"
      },
      "status": "PAID",
      "notes": "Diwali offer applied",
      "createdAt": "2024-10-18T15:20:00.000Z",
      "updatedAt": "2024-10-18T15:25:00.000Z"
    },
    {
      "id": "ord_008",
      "invoiceNumber": "SE/24-25/1017",
      "orderDate": "2024-10-17T12:00:00.000Z",
      "client": {
        "id": "cli_008",
        "name": "Rahul Gupta",
        "businessName": "Gupta Electronics Hub",
        "phone": "+91 98111 22333",
        "email": "rahul@guptaelectronics.in",
        "gstin": "09AABCG9012I1Z8",
        "address": "D-45, Karol Bagh, Gaffar Market, New Delhi - 110005"
      },
      "items": [
        {
          "id": "prd_007",
          "type": "PRODUCT",
          "name": "Samsung 25W Fast Charger",
          "quantity": 20,
          "price": 1499,
          "discount": 2000,
          "taxRate": 18,
          "subtotal": 27980,
          "taxAmount": 5036.40,
          "total": 33016.40
        },
        {
          "id": "prd_012",
          "type": "PRODUCT",
          "name": "MI 33W SonicCharge 2.0",
          "quantity": 15,
          "price": 999,
          "discount": 0,
          "taxRate": 18,
          "subtotal": 14985,
          "taxAmount": 2697.30,
          "total": 17682.30
        }
      ],
      "subtotal": 44965,
      "discountAmount": 2000,
      "cgst": 0,
      "sgst": 0,
      "igst": 7733.70,
      "totalTax": 7733.70,
      "roundOff": -0.70,
      "grandTotal": 50699,
      "amountPaid": 35000,
      "amountDue": 15699,
      "paymentMethod": "BANK_TRANSFER",
      "paymentDetails": {
        "bankName": "HDFC Bank",
        "referenceNumber": "NEFT1234567890",
        "transferDate": "2024-10-17T11:30:00.000Z"
      },
      "status": "PARTIAL",
      "notes": "Bulk wholesale order, 5% dealer discount applied",
      "createdAt": "2024-10-17T12:00:00.000Z",
      "updatedAt": "2024-10-17T12:15:00.000Z"
    }
  ];

  /// Order statuses with display info
  static const List<Map<String, dynamic>> orderStatuses = [
    {"value": "PAID", "label": "Paid", "color": "#10B981"},
    {"value": "PENDING", "label": "Pending", "color": "#F59E0B"},
    {"value": "PARTIAL", "label": "Partial", "color": "#3B82F6"},
    {"value": "UNPAID", "label": "Unpaid", "color": "#EF4444"},
    {"value": "CANCELLED", "label": "Cancelled", "color": "#6B7280"},
    {"value": "REFUNDED", "label": "Refunded", "color": "#8B5CF6"},
  ];

  /// Payment methods
  static const List<Map<String, dynamic>> paymentMethods = [
    {"value": "CASH", "label": "Cash", "icon": "payments"},
    {"value": "UPI", "label": "UPI", "icon": "qr_code"},
    {"value": "CARD", "label": "Card", "icon": "credit_card"},
    {"value": "BANK_TRANSFER", "label": "Bank Transfer", "icon": "account_balance"},
    {"value": "CHEQUE", "label": "Cheque", "icon": "receipt"},
    {"value": "CREDIT", "label": "Credit", "icon": "schedule"},
  ];

  /// Popular UPI apps in India
  static const List<String> popularUpiApps = [
    "Google Pay",
    "PhonePe",
    "Paytm",
    "Amazon Pay",
    "BHIM",
    "WhatsApp Pay",
    "CRED",
  ];

  /// Get orders by status
  static List<Map<String, dynamic>> getByStatus(String status) {
    if (status.toLowerCase() == "all") return orders;
    return orders.where((o) => 
      (o["status"] as String).toLowerCase() == status.toLowerCase()
    ).toList();
  }

  /// Get orders by payment method
  static List<Map<String, dynamic>> getByPaymentMethod(String method) {
    if (method.toLowerCase() == "all") return orders;
    return orders.where((o) => 
      (o["paymentMethod"] as String).toLowerCase() == method.toLowerCase()
    ).toList();
  }

  /// Get pending payments total
  static int get totalPendingAmount {
    return orders.fold(0, (sum, o) => sum + (o["amountDue"] as int));
  }

  /// Get today's orders
  static List<Map<String, dynamic>> get todaysOrders {
    final today = DateTime.now();
    return orders.where((o) {
      final orderDate = DateTime.parse(o["orderDate"] as String);
      return orderDate.year == today.year && 
             orderDate.month == today.month && 
             orderDate.day == today.day;
    }).toList();
  }
}
