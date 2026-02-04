/// Mock Clients Data for BillKaro App
/// Location: lib/data/mock/mock_clients.dart
///
/// Backend API Contract:
/// GET /clients
/// Query: ?search=string&page=1&limit=20
/// Response: { "success": bool, "data": List<Client>, "pagination": {...} }
///
/// GET /clients/:id
/// Response: { "success": bool, "data": Client }
///
/// POST /clients
/// Request: Client (without id, createdAt)
/// Response: { "success": bool, "data": Client }
///
/// PUT /clients/:id
/// Request: Partial<Client>
/// Response: { "success": bool, "data": Client }
///
/// DELETE /clients/:id
/// Response: { "success": bool, "message": string }

class MockClients {
  static const List<Map<String, dynamic>> clients = [
    {
      "id": "cli_001",
      "name": "Amit Patel",
      "businessName": null,
      "type": "individual", // individual | business
      "phone": "+91 98123 45678",
      "alternatePhone": null,
      "email": "amit.patel@gmail.com",
      "gstin": null,
      "panNumber": null,
      "address": {
        "line1": "Flat 302, Shanti Apartments",
        "line2": "Andheri West",
        "city": "Mumbai",
        "state": "Maharashtra",
        "stateCode": "27",
        "pincode": "400058",
        "landmark": "Near DN Nagar Metro"
      },
      "totalOrders": 12,
      "totalSpent": 45680,
      "outstandingAmount": 0,
      "lastOrderDate": "2024-10-24T14:30:00.000Z",
      "notes": "Regular customer, prefers UPI payments",
      "tags": ["regular", "electronics"],
      "createdAt": "2024-01-15T10:00:00.000Z",
      "updatedAt": "2024-10-24T14:30:00.000Z"
    },
    {
      "id": "cli_002",
      "name": "Priya Sharma",
      "businessName": null,
      "type": "individual",
      "phone": "+91 87654 32109",
      "alternatePhone": "+91 22 2567 8900",
      "email": "priya.sharma@yahoo.com",
      "gstin": null,
      "panNumber": null,
      "address": {
        "line1": "15, Sunder Nagar",
        "line2": "Malad East",
        "city": "Mumbai",
        "state": "Maharashtra",
        "stateCode": "27",
        "pincode": "400097",
        "landmark": null
      },
      "totalOrders": 8,
      "totalSpent": 23450,
      "outstandingAmount": 0,
      "lastOrderDate": "2024-10-23T11:15:00.000Z",
      "notes": null,
      "tags": ["regular"],
      "createdAt": "2024-03-20T09:00:00.000Z",
      "updatedAt": "2024-10-23T11:15:00.000Z"
    },
    {
      "id": "cli_003",
      "name": "Mohammed Farhan",
      "businessName": "Farhan Traders",
      "type": "business",
      "phone": "+91 80123 45678",
      "alternatePhone": null,
      "email": "farhan@farhantraders.in",
      "gstin": "27AABCF1234G1ZH",
      "panNumber": "AABCF1234G",
      "address": {
        "line1": "Shop 5, Crawford Market",
        "line2": "CST Area",
        "city": "Mumbai",
        "state": "Maharashtra",
        "stateCode": "27",
        "pincode": "400001",
        "landmark": "Near GPO"
      },
      "totalOrders": 45,
      "totalSpent": 289500,
      "outstandingAmount": 15000,
      "lastOrderDate": "2024-10-20T18:00:00.000Z",
      "notes": "Wholesale customer, Net 15 payment terms",
      "tags": ["wholesale", "b2b", "credit"],
      "createdAt": "2023-06-10T11:00:00.000Z",
      "updatedAt": "2024-10-20T18:00:00.000Z"
    },
    {
      "id": "cli_004",
      "name": "Sunita Devi",
      "businessName": null,
      "type": "individual",
      "phone": "+91 91234 56789",
      "alternatePhone": null,
      "email": null,
      "gstin": null,
      "panNumber": null,
      "address": {
        "line1": "House No. 45",
        "line2": "Sector 15, Rohini",
        "city": "New Delhi",
        "state": "Delhi",
        "stateCode": "07",
        "pincode": "110089",
        "landmark": "Near Metro Pillar 412"
      },
      "totalOrders": 3,
      "totalSpent": 4560,
      "outstandingAmount": 0,
      "lastOrderDate": "2024-10-21T16:20:00.000Z",
      "notes": null,
      "tags": [],
      "createdAt": "2024-09-05T14:00:00.000Z",
      "updatedAt": "2024-10-21T16:20:00.000Z"
    },
    {
      "id": "cli_005",
      "name": "Vikram Singh",
      "businessName": null,
      "type": "individual",
      "phone": "+91 99001 23456",
      "alternatePhone": null,
      "email": "vikram.singh@outlook.com",
      "gstin": null,
      "panNumber": null,
      "address": {
        "line1": "A-12, Green Park Extension",
        "line2": null,
        "city": "New Delhi",
        "state": "Delhi",
        "stateCode": "07",
        "pincode": "110016",
        "landmark": "Opposite Deer Park"
      },
      "totalOrders": 6,
      "totalSpent": 18900,
      "outstandingAmount": 0,
      "lastOrderDate": "2024-10-19T10:45:00.000Z",
      "notes": "Prefers home delivery",
      "tags": ["delivery"],
      "createdAt": "2024-02-28T16:00:00.000Z",
      "updatedAt": "2024-10-19T10:45:00.000Z"
    },
    {
      "id": "cli_006",
      "name": "Ananya Reddy",
      "businessName": "Reddy Enterprises",
      "type": "business",
      "phone": "+91 88776 65544",
      "alternatePhone": "+91 40 2345 6789",
      "email": "ananya@reddyenterprises.in",
      "gstin": "36AABCR5678H1Z3",
      "panNumber": "AABCR5678H",
      "address": {
        "line1": "Plot 23, HITEC City",
        "line2": "Madhapur",
        "city": "Hyderabad",
        "state": "Telangana",
        "stateCode": "36",
        "pincode": "500081",
        "landmark": "Near Cyber Towers"
      },
      "totalOrders": 28,
      "totalSpent": 156780,
      "outstandingAmount": 21000,
      "lastOrderDate": "2024-10-22T09:45:00.000Z",
      "notes": "Corporate client, requires GST invoice always",
      "tags": ["corporate", "b2b", "credit"],
      "createdAt": "2023-11-20T10:00:00.000Z",
      "updatedAt": "2024-10-22T09:45:00.000Z"
    },
    {
      "id": "cli_007",
      "name": "Lakshmi Iyer",
      "businessName": null,
      "type": "individual",
      "phone": "+91 94440 12345",
      "alternatePhone": null,
      "email": "lakshmi.iyer@gmail.com",
      "gstin": null,
      "panNumber": null,
      "address": {
        "line1": "12/5, Anna Nagar East",
        "line2": "2nd Avenue",
        "city": "Chennai",
        "state": "Tamil Nadu",
        "stateCode": "33",
        "pincode": "600102",
        "landmark": "Near Anna Arch"
      },
      "totalOrders": 5,
      "totalSpent": 12340,
      "outstandingAmount": 0,
      "lastOrderDate": "2024-10-15T13:30:00.000Z",
      "notes": null,
      "tags": ["regular"],
      "createdAt": "2024-05-12T11:00:00.000Z",
      "updatedAt": "2024-10-15T13:30:00.000Z"
    },
    {
      "id": "cli_008",
      "name": "Rahul Gupta",
      "businessName": "Gupta Electronics Hub",
      "type": "business",
      "phone": "+91 98111 22333",
      "alternatePhone": null,
      "email": "rahul@guptaelectronics.in",
      "gstin": "09AABCG9012I1Z8",
      "panNumber": "AABCG9012I",
      "address": {
        "line1": "D-45, Karol Bagh",
        "line2": "Gaffar Market",
        "city": "New Delhi",
        "state": "Delhi",
        "stateCode": "07",
        "pincode": "110005",
        "landmark": "Near Karol Bagh Metro"
      },
      "totalOrders": 67,
      "totalSpent": 478900,
      "outstandingAmount": 35000,
      "lastOrderDate": "2024-10-24T17:00:00.000Z",
      "notes": "Bulk buyer, 5% discount agreed",
      "tags": ["wholesale", "b2b", "credit", "vip"],
      "createdAt": "2023-04-01T09:00:00.000Z",
      "updatedAt": "2024-10-24T17:00:00.000Z"
    },
    {
      "id": "cli_009",
      "name": "Neha Kapoor",
      "businessName": null,
      "type": "individual",
      "phone": "+91 70123 45678",
      "alternatePhone": null,
      "email": "neha.kapoor@icloud.com",
      "gstin": null,
      "panNumber": null,
      "address": {
        "line1": "B-wing, Sea View Apartments",
        "line2": "Bandra West",
        "city": "Mumbai",
        "state": "Maharashtra",
        "stateCode": "27",
        "pincode": "400050",
        "landmark": "Near Bandstand"
      },
      "totalOrders": 4,
      "totalSpent": 8750,
      "outstandingAmount": 0,
      "lastOrderDate": "2024-10-18T15:20:00.000Z",
      "notes": null,
      "tags": [],
      "createdAt": "2024-07-22T12:00:00.000Z",
      "updatedAt": "2024-10-18T15:20:00.000Z"
    },
    {
      "id": "cli_010",
      "name": "Arjun Menon",
      "businessName": "TechHub Solutions",
      "type": "business",
      "phone": "+91 90876 54321",
      "alternatePhone": "+91 80 4567 8901",
      "email": "arjun@techhubsolutions.in",
      "gstin": "29AABCT3456J1Z2",
      "panNumber": "AABCT3456J",
      "address": {
        "line1": "3rd Floor, Tech Park",
        "line2": "Whitefield",
        "city": "Bangalore",
        "state": "Karnataka",
        "stateCode": "29",
        "pincode": "560066",
        "landmark": "Near ITPL"
      },
      "totalOrders": 34,
      "totalSpent": 234560,
      "outstandingAmount": 0,
      "lastOrderDate": "2024-10-23T11:00:00.000Z",
      "notes": "IT company, prefers online payments",
      "tags": ["corporate", "b2b"],
      "createdAt": "2023-08-15T10:00:00.000Z",
      "updatedAt": "2024-10-23T11:00:00.000Z"
    }
  ];

  /// Quick search clients (returns lightweight data for dropdowns)
  static List<Map<String, dynamic>> get clientsForDropdown {
    return clients.map((c) => {
      "id": c["id"],
      "name": c["name"],
      "businessName": c["businessName"],
      "phone": c["phone"],
      "type": c["type"],
    }).toList();
  }

  /// Get clients with outstanding payments
  static List<Map<String, dynamic>> get clientsWithDues {
    return clients.where((c) => (c["outstandingAmount"] as int) > 0).toList();
  }

  /// Client types for filter
  static const List<String> clientTypes = ["all", "individual", "business"];

  /// Common tags used for clients
  static const List<String> commonTags = [
    "regular",
    "wholesale",
    "b2b",
    "corporate",
    "credit",
    "vip",
    "delivery",
    "electronics",
  ];
}
