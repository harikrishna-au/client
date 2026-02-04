/// Mock Services Data for BillKaro App
/// Location: lib/data/mock/mock_services.dart
///
/// Backend API Contract:
/// GET /catalogue/services
/// Query: ?search=string&category=string&page=1&limit=20
/// Response: { "success": bool, "data": List<Service>, "pagination": {...} }
///
/// GET /catalogue/services/:id
/// Response: { "success": bool, "data": Service }
///
/// POST /catalogue/services
/// Request: Service (without id, createdAt)
/// Response: { "success": bool, "data": Service }
///
/// PUT /catalogue/services/:id
/// Request: Partial<Service>
/// Response: { "success": bool, "data": Service }
///
/// DELETE /catalogue/services/:id
/// Response: { "success": bool, "message": string }

class MockServices {
  static const List<Map<String, dynamic>> services = [
    {
      "id": "srv_001",
      "type": "SERVICE",
      "name": "Mobile Screen Replacement",
      "description": "Original display replacement with 3 months warranty",
      "category": "Repair",
      "categoryIcon": "build",
      "price": 2500,
      "minPrice": 1500, // Price can vary based on model
      "maxPrice": 8000,
      "duration": "2-3 hours",
      "durationMinutes": 180,
      "sacCode": "998714",
      "taxRate": 18,
      "isActive": true,
      "requiresAppointment": false,
      "availableSlots": null,
      "createdAt": "2024-01-10T10:00:00.000Z",
      "updatedAt": "2024-10-20T14:30:00.000Z"
    },
    {
      "id": "srv_002",
      "type": "SERVICE",
      "name": "Battery Replacement",
      "description": "Original battery with 6 months warranty",
      "category": "Repair",
      "categoryIcon": "battery_alert",
      "price": 800,
      "minPrice": 500,
      "maxPrice": 3000,
      "duration": "30-45 mins",
      "durationMinutes": 45,
      "sacCode": "998714",
      "taxRate": 18,
      "isActive": true,
      "requiresAppointment": false,
      "availableSlots": null,
      "createdAt": "2024-01-15T11:00:00.000Z",
      "updatedAt": "2024-10-22T09:00:00.000Z"
    },
    {
      "id": "srv_003",
      "type": "SERVICE",
      "name": "Data Recovery",
      "description": "Recovery from damaged/formatted storage devices",
      "category": "Service",
      "categoryIcon": "restore",
      "price": 2500,
      "minPrice": 1500,
      "maxPrice": 5000,
      "duration": "1-2 days",
      "durationMinutes": 2880,
      "sacCode": "998314",
      "taxRate": 18,
      "isActive": true,
      "requiresAppointment": true,
      "availableSlots": ["10:00 AM", "02:00 PM", "04:00 PM"],
      "createdAt": "2024-02-01T09:00:00.000Z",
      "updatedAt": "2024-10-18T16:00:00.000Z"
    },
    {
      "id": "srv_004",
      "type": "SERVICE",
      "name": "Screen Guard Installation",
      "description": "Bubble-free installation with precision alignment",
      "category": "Installation",
      "categoryIcon": "screen_lock_portrait",
      "price": 50,
      "minPrice": 50,
      "maxPrice": 150,
      "duration": "10 mins",
      "durationMinutes": 10,
      "sacCode": "998714",
      "taxRate": 18,
      "isActive": true,
      "requiresAppointment": false,
      "availableSlots": null,
      "createdAt": "2024-01-01T09:00:00.000Z",
      "updatedAt": "2024-10-24T10:00:00.000Z"
    },
    {
      "id": "srv_005",
      "type": "SERVICE",
      "name": "Laptop Service (Basic)",
      "description": "Cleaning, thermal paste replacement, OS tune-up",
      "category": "Maintenance",
      "categoryIcon": "laptop",
      "price": 999,
      "minPrice": 799,
      "maxPrice": 1499,
      "duration": "3-4 hours",
      "durationMinutes": 240,
      "sacCode": "998716",
      "taxRate": 18,
      "isActive": true,
      "requiresAppointment": true,
      "availableSlots": ["10:00 AM", "02:00 PM"],
      "createdAt": "2024-03-10T10:00:00.000Z",
      "updatedAt": "2024-10-19T11:00:00.000Z"
    },
    {
      "id": "srv_006",
      "type": "SERVICE",
      "name": "Software Installation",
      "description": "OS installation, drivers, essential software setup",
      "category": "Installation",
      "categoryIcon": "install_desktop",
      "price": 500,
      "minPrice": 300,
      "maxPrice": 800,
      "duration": "1-2 hours",
      "durationMinutes": 120,
      "sacCode": "998314",
      "taxRate": 18,
      "isActive": true,
      "requiresAppointment": false,
      "availableSlots": null,
      "createdAt": "2024-01-20T11:00:00.000Z",
      "updatedAt": "2024-10-21T14:00:00.000Z"
    },
    {
      "id": "srv_007",
      "type": "SERVICE",
      "name": "AMC - Annual (Mobile)",
      "description": "Unlimited repairs, priority service, free checkups",
      "category": "Maintenance",
      "categoryIcon": "verified_user",
      "price": 4999,
      "minPrice": 4999,
      "maxPrice": 4999,
      "duration": "12 months",
      "durationMinutes": null,
      "sacCode": "998716",
      "taxRate": 18,
      "isActive": true,
      "requiresAppointment": false,
      "availableSlots": null,
      "createdAt": "2024-04-01T09:00:00.000Z",
      "updatedAt": "2024-10-15T10:00:00.000Z"
    },
    {
      "id": "srv_008",
      "type": "SERVICE",
      "name": "AMC - Quarterly (Laptop)",
      "description": "Quarterly maintenance, priority support, minor repairs",
      "category": "Maintenance",
      "categoryIcon": "verified_user",
      "price": 2499,
      "minPrice": 2499,
      "maxPrice": 2499,
      "duration": "3 months",
      "durationMinutes": null,
      "sacCode": "998716",
      "taxRate": 18,
      "isActive": true,
      "requiresAppointment": false,
      "availableSlots": null,
      "createdAt": "2024-04-01T09:00:00.000Z",
      "updatedAt": "2024-10-16T11:00:00.000Z"
    },
    {
      "id": "srv_009",
      "type": "SERVICE",
      "name": "Charging Port Repair",
      "description": "Port cleaning or replacement with 1 month warranty",
      "category": "Repair",
      "categoryIcon": "power",
      "price": 400,
      "minPrice": 200,
      "maxPrice": 1200,
      "duration": "30 mins",
      "durationMinutes": 30,
      "sacCode": "998714",
      "taxRate": 18,
      "isActive": true,
      "requiresAppointment": false,
      "availableSlots": null,
      "createdAt": "2024-02-15T10:00:00.000Z",
      "updatedAt": "2024-10-23T09:00:00.000Z"
    },
    {
      "id": "srv_010",
      "type": "SERVICE",
      "name": "Water Damage Repair",
      "description": "Complete diagnosis and repair of water damaged devices",
      "category": "Repair",
      "categoryIcon": "water_drop",
      "price": 1500,
      "minPrice": 800,
      "maxPrice": 4000,
      "duration": "1-3 days",
      "durationMinutes": 4320,
      "sacCode": "998714",
      "taxRate": 18,
      "isActive": true,
      "requiresAppointment": true,
      "availableSlots": ["10:00 AM", "11:00 AM", "03:00 PM"],
      "createdAt": "2024-03-01T11:00:00.000Z",
      "updatedAt": "2024-10-20T15:00:00.000Z"
    },
    {
      "id": "srv_011",
      "type": "SERVICE",
      "name": "Home Visit - Diagnosis",
      "description": "On-site device diagnosis within city limits",
      "category": "Consultation",
      "categoryIcon": "home",
      "price": 299,
      "minPrice": 299,
      "maxPrice": 499,
      "duration": "Varies",
      "durationMinutes": 60,
      "sacCode": "998716",
      "taxRate": 18,
      "isActive": true,
      "requiresAppointment": true,
      "availableSlots": ["10:00 AM", "02:00 PM", "05:00 PM"],
      "createdAt": "2024-05-01T09:00:00.000Z",
      "updatedAt": "2024-10-22T10:00:00.000Z"
    },
    {
      "id": "srv_012",
      "type": "SERVICE",
      "name": "Express Repair (Same Day)",
      "description": "Priority repair service completed within 4 hours",
      "category": "Repair",
      "categoryIcon": "speed",
      "price": 500,
      "minPrice": 500,
      "maxPrice": 500,
      "duration": "< 4 hours",
      "durationMinutes": 240,
      "sacCode": "998714",
      "taxRate": 18,
      "isActive": true,
      "requiresAppointment": false,
      "availableSlots": null,
      "createdAt": "2024-06-01T10:00:00.000Z",
      "updatedAt": "2024-10-24T08:00:00.000Z"
    }
  ];

  /// Service categories with icons
  static const List<Map<String, String>> categories = [
    {"name": "Repair", "icon": "build"},
    {"name": "Installation", "icon": "install_desktop"},
    {"name": "Maintenance", "icon": "settings"},
    {"name": "Consultation", "icon": "support_agent"},
    {"name": "Design", "icon": "brush"},
    {"name": "Delivery", "icon": "local_shipping"},
    {"name": "Training", "icon": "school"},
    {"name": "Other", "icon": "miscellaneous_services"},
  ];

  /// Common SAC codes for services in India
  static const List<Map<String, String>> commonSacCodes = [
    {"code": "998314", "description": "IT support and software services"},
    {"code": "998714", "description": "Repair of consumer electronics"},
    {"code": "998716", "description": "Maintenance and repair services"},
    {"code": "998599", "description": "Other professional services"},
    {"code": "996311", "description": "Transport and delivery services"},
  ];

  /// Duration options for quick selection
  static const List<Map<String, dynamic>> durationOptions = [
    {"label": "15 mins", "minutes": 15},
    {"label": "30 mins", "minutes": 30},
    {"label": "1 hour", "minutes": 60},
    {"label": "2 hours", "minutes": 120},
    {"label": "3 hours", "minutes": 180},
    {"label": "Half day", "minutes": 240},
    {"label": "Full day", "minutes": 480},
    {"label": "1-2 days", "minutes": 2880},
    {"label": "1 week", "minutes": 10080},
    {"label": "1 month", "minutes": null},
    {"label": "3 months", "minutes": null},
    {"label": "6 months", "minutes": null},
    {"label": "12 months", "minutes": null},
    {"label": "Ongoing", "minutes": null},
  ];

  /// Get services by category
  static List<Map<String, dynamic>> getByCategory(String category) {
    if (category.toLowerCase() == "all") return services;
    return services.where((s) => 
      (s["category"] as String).toLowerCase() == category.toLowerCase()
    ).toList();
  }

  /// Get services requiring appointment
  static List<Map<String, dynamic>> get appointmentServices {
    return services.where((s) => s["requiresAppointment"] == true).toList();
  }
}
