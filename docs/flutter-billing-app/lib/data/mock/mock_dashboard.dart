/// Mock Dashboard Data for BillKaro App
/// Location: lib/data/mock/mock_dashboard.dart
///
/// Backend API Contract:
/// GET /dashboard/stats
/// Query: ?period=today|this_week|this_month|last_month|this_year|custom&start_date=ISO&end_date=ISO
/// Response: { "success": bool, "data": DashboardStats }
///
/// GET /dashboard/chart
/// Query: ?period=this_month&type=revenue|sales
/// Response: { "success": bool, "data": ChartData }
///
/// GET /dashboard/top-items
/// Query: ?period=this_month&limit=5
/// Response: { "success": bool, "data": List<TopItem> }

class MockDashboard {
  /// Dashboard overview stats
  static const Map<String, dynamic> todayStats = {
    "date": "2024-10-24",
    "totalRevenue": 12450,
    "totalSales": 8,
    "avgOrderValue": 1556.25,
    "itemsSold": 23,
    "newClients": 2,
    "pendingPayments": 3874,
    "comparison": {
      "revenue": {"value": 8.5, "trend": "up"},
      "sales": {"value": 14.3, "trend": "up"},
    }
  };

  static const Map<String, dynamic> thisWeekStats = {
    "period": "this_week",
    "startDate": "2024-10-21",
    "endDate": "2024-10-27",
    "totalRevenue": 78650,
    "totalSales": 42,
    "avgOrderValue": 1872.62,
    "itemsSold": 156,
    "newClients": 5,
    "pendingPayments": 21000,
    "comparison": {
      "revenue": {"value": 15.2, "trend": "up"},
      "sales": {"value": 10.5, "trend": "up"},
    }
  };

  static const Map<String, dynamic> thisMonthStats = {
    "period": "this_month",
    "startDate": "2024-10-01",
    "endDate": "2024-10-31",
    "totalRevenue": 245280,
    "totalSales": 342,
    "avgOrderValue": 717.31,
    "itemsSold": 1250,
    "newClients": 18,
    "pendingPayments": 71000,
    "comparison": {
      "revenue": {"value": 12.5, "trend": "up"},
      "sales": {"value": 8.2, "trend": "up"},
    }
  };

  static const Map<String, dynamic> lastMonthStats = {
    "period": "last_month",
    "startDate": "2024-09-01",
    "endDate": "2024-09-30",
    "totalRevenue": 218026,
    "totalSales": 316,
    "avgOrderValue": 690.02,
    "itemsSold": 1180,
    "newClients": 14,
    "pendingPayments": 45000,
    "comparison": {
      "revenue": {"value": 5.8, "trend": "up"},
      "sales": {"value": 3.2, "trend": "up"},
    }
  };

  /// Revenue chart data (for area/line chart)
  static const Map<String, dynamic> revenueChartThisMonth = {
    "period": "this_month",
    "labels": ["1", "5", "10", "15", "20", "24"],
    "datasets": [
      {
        "label": "Revenue",
        "data": [8500, 12000, 9800, 15600, 18200, 12450],
        "color": "#2563EB"
      },
      {
        "label": "Last Month",
        "data": [7200, 10500, 8900, 13200, 15800, 11200],
        "color": "#94A3B8"
      }
    ]
  };

  /// Daily revenue for the month (for detailed chart)
  static const List<Map<String, dynamic>> dailyRevenueOctober = [
    {"date": "2024-10-01", "revenue": 8500, "orders": 12},
    {"date": "2024-10-02", "revenue": 6200, "orders": 8},
    {"date": "2024-10-03", "revenue": 9100, "orders": 14},
    {"date": "2024-10-04", "revenue": 7800, "orders": 11},
    {"date": "2024-10-05", "revenue": 12000, "orders": 18},
    {"date": "2024-10-06", "revenue": 5400, "orders": 7},
    {"date": "2024-10-07", "revenue": 4200, "orders": 5},
    {"date": "2024-10-08", "revenue": 8900, "orders": 13},
    {"date": "2024-10-09", "revenue": 10200, "orders": 15},
    {"date": "2024-10-10", "revenue": 9800, "orders": 14},
    {"date": "2024-10-11", "revenue": 11500, "orders": 16},
    {"date": "2024-10-12", "revenue": 14200, "orders": 20},
    {"date": "2024-10-13", "revenue": 6800, "orders": 9},
    {"date": "2024-10-14", "revenue": 5100, "orders": 6},
    {"date": "2024-10-15", "revenue": 15600, "orders": 22},
    {"date": "2024-10-16", "revenue": 12400, "orders": 17},
    {"date": "2024-10-17", "revenue": 13800, "orders": 19},
    {"date": "2024-10-18", "revenue": 16500, "orders": 24},
    {"date": "2024-10-19", "revenue": 18900, "orders": 28},
    {"date": "2024-10-20", "revenue": 18200, "orders": 26},
    {"date": "2024-10-21", "revenue": 8400, "orders": 11},
    {"date": "2024-10-22", "revenue": 9600, "orders": 13},
    {"date": "2024-10-23", "revenue": 11200, "orders": 15},
    {"date": "2024-10-24", "revenue": 12450, "orders": 8},
  ];

  /// Top selling items
  static const List<Map<String, dynamic>> topSellingItemsThisMonth = [
    {
      "id": "srv_001",
      "type": "SERVICE",
      "name": "Mobile Screen Replacement",
      "subtitle": "Repair Service",
      "icon": "build",
      "totalRevenue": 52450,
      "unitsSold": 82,
      "avgPrice": 639.63,
      "percentOfTotal": 21.4
    },
    {
      "id": "prd_007",
      "type": "PRODUCT",
      "name": "Samsung 25W Fast Charger",
      "subtitle": "Accessories",
      "icon": "battery_charging_full",
      "totalRevenue": 28920,
      "unitsSold": 145,
      "avgPrice": 199.45,
      "percentOfTotal": 11.8
    },
    {
      "id": "srv_007",
      "type": "SERVICE",
      "name": "AMC - Annual (Mobile)",
      "subtitle": "Maintenance Contract",
      "icon": "verified_user",
      "totalRevenue": 35600,
      "unitsSold": 12,
      "avgPrice": 2966.67,
      "percentOfTotal": 14.5
    },
    {
      "id": "prd_002",
      "type": "PRODUCT",
      "name": "boAt Airdopes 141",
      "subtitle": "Earbuds",
      "icon": "headphones",
      "totalRevenue": 24680,
      "unitsSold": 98,
      "avgPrice": 251.84,
      "percentOfTotal": 10.1
    },
    {
      "id": "prd_001",
      "type": "PRODUCT",
      "name": "Samsung Galaxy M34 5G",
      "subtitle": "Mobile Phone",
      "icon": "smartphone",
      "totalRevenue": 22199,
      "unitsSold": 6,
      "avgPrice": 3699.83,
      "percentOfTotal": 9.0
    }
  ];

  /// Top clients by revenue
  static const List<Map<String, dynamic>> topClientsThisMonth = [
    {
      "id": "cli_008",
      "name": "Rahul Gupta",
      "businessName": "Gupta Electronics Hub",
      "phone": "+91 98111 22333",
      "totalRevenue": 78500,
      "totalOrders": 12,
      "avgOrderValue": 6541.67,
      "type": "business"
    },
    {
      "id": "cli_006",
      "name": "Ananya Reddy",
      "businessName": "Reddy Enterprises",
      "phone": "+91 88776 65544",
      "totalRevenue": 45600,
      "totalOrders": 8,
      "avgOrderValue": 5700,
      "type": "business"
    },
    {
      "id": "cli_003",
      "name": "Mohammed Farhan",
      "businessName": "Farhan Traders",
      "phone": "+91 80123 45678",
      "totalRevenue": 38900,
      "totalOrders": 15,
      "avgOrderValue": 2593.33,
      "type": "business"
    },
    {
      "id": "cli_010",
      "name": "Arjun Menon",
      "businessName": "TechHub Solutions",
      "phone": "+91 90876 54321",
      "totalRevenue": 28400,
      "totalOrders": 6,
      "avgOrderValue": 4733.33,
      "type": "business"
    },
    {
      "id": "cli_001",
      "name": "Amit Patel",
      "businessName": null,
      "phone": "+91 98123 45678",
      "totalRevenue": 12800,
      "totalOrders": 8,
      "avgOrderValue": 1600,
      "type": "individual"
    }
  ];

  /// Payment method breakdown
  static const Map<String, dynamic> paymentBreakdownThisMonth = {
    "period": "this_month",
    "total": 245280,
    "breakdown": [
      {"method": "UPI", "amount": 98112, "percentage": 40, "count": 145},
      {"method": "CASH", "amount": 61320, "percentage": 25, "count": 98},
      {"method": "CARD", "amount": 36792, "percentage": 15, "count": 52},
      {"method": "BANK_TRANSFER", "amount": 29434, "percentage": 12, "count": 28},
      {"method": "CREDIT", "amount": 19622, "percentage": 8, "count": 19},
    ]
  };

  /// Category-wise sales breakdown
  static const List<Map<String, dynamic>> categoryBreakdownThisMonth = [
    {"category": "Accessories", "revenue": 89500, "percentage": 36.5, "items": 580},
    {"category": "Repair", "revenue": 68200, "percentage": 27.8, "items": 124},
    {"category": "Mobile", "revenue": 45800, "percentage": 18.7, "items": 18},
    {"category": "Maintenance", "revenue": 28600, "percentage": 11.7, "items": 45},
    {"category": "Other", "revenue": 13180, "percentage": 5.3, "items": 32},
  ];

  /// Quick stats for home widget
  static const Map<String, dynamic> quickStats = {
    "pendingOrders": 5,
    "lowStockItems": 3,
    "duePayments": 4,
    "todayAppointments": 2
  };

  /// Recent activity feed
  static const List<Map<String, dynamic>> recentActivity = [
    {
      "id": "act_001",
      "type": "order",
      "title": "New order #1024",
      "subtitle": "Amit Patel - ₹450",
      "timestamp": "2024-10-24T14:30:00.000Z",
      "icon": "receipt"
    },
    {
      "id": "act_002",
      "type": "payment",
      "title": "Payment received",
      "subtitle": "Order #1023 - ₹1,200 (Partial)",
      "timestamp": "2024-10-23T11:20:00.000Z",
      "icon": "payments"
    },
    {
      "id": "act_003",
      "type": "client",
      "title": "New client added",
      "subtitle": "Neha Kapoor",
      "timestamp": "2024-10-22T16:00:00.000Z",
      "icon": "person_add"
    },
    {
      "id": "act_004",
      "type": "stock",
      "title": "Low stock alert",
      "subtitle": "OnePlus Nord CE 3 Lite - 8 units left",
      "timestamp": "2024-10-22T10:00:00.000Z",
      "icon": "inventory"
    },
    {
      "id": "act_005",
      "type": "order",
      "title": "Order pending payment",
      "subtitle": "Reddy Enterprises - ₹1,06,194 due",
      "timestamp": "2024-10-22T09:50:00.000Z",
      "icon": "pending"
    }
  ];

  /// Available report periods
  static const List<Map<String, String>> reportPeriods = [
    {"value": "today", "label": "Today"},
    {"value": "yesterday", "label": "Yesterday"},
    {"value": "this_week", "label": "This Week"},
    {"value": "last_week", "label": "Last Week"},
    {"value": "this_month", "label": "This Month"},
    {"value": "last_month", "label": "Last Month"},
    {"value": "this_quarter", "label": "This Quarter"},
    {"value": "this_year", "label": "This Year (FY 24-25)"},
    {"value": "custom", "label": "Custom Range"},
  ];

  /// Get stats by period
  static Map<String, dynamic> getStatsByPeriod(String period) {
    switch (period) {
      case "today":
        return todayStats;
      case "this_week":
        return thisWeekStats;
      case "this_month":
        return thisMonthStats;
      case "last_month":
        return lastMonthStats;
      default:
        return thisMonthStats;
    }
  }
}
