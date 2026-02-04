/// Mock Users Data for BillKaro App
/// Location: lib/data/mock/mock_users.dart
/// 
/// Backend API Contract:
/// POST /auth/login
/// Request: { "email": string, "password": string }
/// Response: { "success": bool, "data": User, "token": string }
/// 
/// GET /auth/profile
/// Response: { "success": bool, "data": User }

class MockUsers {
  static const List<Map<String, dynamic>> users = [
    {
      "id": "usr_001",
      "email": "rajesh@sharmaelectronics.in",
      "password": "demo123", // Only for mock, never store plain passwords
      "profile": {
        "ownerName": "Rajesh Sharma",
        "businessName": "Sharma Electronics",
        "businessType": "electronics",
        "phone": "+91 98765 43210",
        "alternatePhone": "+91 22 2567 8901",
        "email": "rajesh@sharmaelectronics.in",
        "gstin": "27AADCS1234F1ZH",
        "panNumber": "AADCS1234F",
        "address": {
          "line1": "Shop No. 12, Laxmi Market",
          "line2": "Dadar West",
          "city": "Mumbai",
          "state": "Maharashtra",
          "stateCode": "27",
          "pincode": "400028",
          "landmark": "Near Dadar Station"
        },
        "bankDetails": {
          "accountName": "Sharma Electronics",
          "accountNumber": "50100012345678",
          "ifscCode": "HDFC0001234",
          "bankName": "HDFC Bank",
          "branch": "Dadar West"
        },
        "logo": null,
        "signature": null,
        "invoicePrefix": "SE",
        "financialYear": "2024-25",
        "createdAt": "2023-04-01T00:00:00.000Z",
        "updatedAt": "2024-10-20T10:30:00.000Z"
      }
    },
    {
      "id": "usr_002",
      "email": "priya@patelmedicose.in",
      "password": "demo123",
      "profile": {
        "ownerName": "Priya Patel",
        "businessName": "Patel Medicose",
        "businessType": "medical",
        "phone": "+91 94261 78901",
        "alternatePhone": null,
        "email": "priya@patelmedicose.in",
        "gstin": "24AABCP5678G1Z2",
        "panNumber": "AABCP5678G",
        "address": {
          "line1": "15, Ashram Road",
          "line2": "Navrangpura",
          "city": "Ahmedabad",
          "state": "Gujarat",
          "stateCode": "24",
          "pincode": "380009",
          "landmark": "Opposite City Gold Cinema"
        },
        "bankDetails": {
          "accountName": "Patel Medicose",
          "accountNumber": "1234567890123456",
          "ifscCode": "SBIN0001234",
          "bankName": "State Bank of India",
          "branch": "Navrangpura"
        },
        "logo": null,
        "signature": null,
        "invoicePrefix": "PM",
        "financialYear": "2024-25",
        "createdAt": "2022-08-15T00:00:00.000Z",
        "updatedAt": "2024-10-18T14:20:00.000Z"
      }
    },
    {
      "id": "usr_003",
      "email": "vikram@singhservices.in",
      "password": "demo123",
      "profile": {
        "ownerName": "Vikram Singh",
        "businessName": "Singh AC Services",
        "businessType": "services",
        "phone": "+91 99100 23456",
        "alternatePhone": "+91 11 2567 1234",
        "email": "vikram@singhservices.in",
        "gstin": "07AAUFS9012H1Z5",
        "panNumber": "AAUFS9012H",
        "address": {
          "line1": "B-42, Lajpat Nagar-II",
          "line2": "Near Central Market",
          "city": "New Delhi",
          "state": "Delhi",
          "stateCode": "07",
          "pincode": "110024",
          "landmark": "Behind HDFC Bank"
        },
        "bankDetails": {
          "accountName": "Singh AC Services",
          "accountNumber": "9876543210123",
          "ifscCode": "ICIC0001234",
          "bankName": "ICICI Bank",
          "branch": "Lajpat Nagar"
        },
        "logo": null,
        "signature": null,
        "invoicePrefix": "SAS",
        "financialYear": "2024-25",
        "createdAt": "2021-01-10T00:00:00.000Z",
        "updatedAt": "2024-10-22T09:15:00.000Z"
      }
    }
  ];

  /// Demo credentials for testing
  static const Map<String, String> demoCredentials = {
    "email": "rajesh@sharmaelectronics.in",
    "password": "demo123",
  };

  /// State codes for GSTIN validation
  static const Map<String, String> indianStateCodes = {
    "01": "Jammu & Kashmir",
    "02": "Himachal Pradesh",
    "03": "Punjab",
    "04": "Chandigarh",
    "05": "Uttarakhand",
    "06": "Haryana",
    "07": "Delhi",
    "08": "Rajasthan",
    "09": "Uttar Pradesh",
    "10": "Bihar",
    "11": "Sikkim",
    "12": "Arunachal Pradesh",
    "13": "Nagaland",
    "14": "Manipur",
    "15": "Mizoram",
    "16": "Tripura",
    "17": "Meghalaya",
    "18": "Assam",
    "19": "West Bengal",
    "20": "Jharkhand",
    "21": "Odisha",
    "22": "Chhattisgarh",
    "23": "Madhya Pradesh",
    "24": "Gujarat",
    "26": "Dadra & Nagar Haveli and Daman & Diu",
    "27": "Maharashtra",
    "28": "Andhra Pradesh (Old)",
    "29": "Karnataka",
    "30": "Goa",
    "31": "Lakshadweep",
    "32": "Kerala",
    "33": "Tamil Nadu",
    "34": "Puducherry",
    "35": "Andaman & Nicobar Islands",
    "36": "Telangana",
    "37": "Andhra Pradesh",
    "38": "Ladakh",
  };
}
