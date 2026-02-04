# BillKaro - Backend API Specification

## Overview

This document outlines the API endpoints required for the BillKaro billing app. The Flutter app is currently using mock data that follows this exact structure, making it easy to swap to real APIs.

## Base Configuration

```
Base URL: https://api.billkaro.in/v1
Content-Type: application/json
Authentication: Bearer Token (JWT)
```

## Response Format

All API responses should follow this structure:

```json
{
  "success": true,
  "data": { ... },
  "message": "Optional message",
  "pagination": {
    "page": 1,
    "limit": 20,
    "total": 150,
    "totalPages": 8
  }
}
```

Error Response:
```json
{
  "success": false,
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Human readable message",
    "details": { ... }
  }
}
```

---

## Authentication Endpoints

### POST /auth/login
Login with email and password.

**Request:**
```json
{
  "email": "rajesh@sharmaelectronics.in",
  "password": "password123"
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "user": {
      "id": "usr_001",
      "email": "rajesh@sharmaelectronics.in",
      "profile": {
        "ownerName": "Rajesh Sharma",
        "businessName": "Sharma Electronics",
        "businessType": "electronics",
        "phone": "+91 98765 43210",
        "gstin": "27AADCS1234F1ZH",
        "address": { ... }
      }
    },
    "token": "eyJhbGciOiJIUzI1NiIs...",
    "refreshToken": "eyJhbGciOiJIUzI1NiIs..."
  }
}
```

### POST /auth/refresh
Refresh access token.

### GET /auth/profile
Get current user profile.

### PUT /auth/profile
Update user profile.

---

## Dashboard Endpoints

### GET /dashboard/stats
Get dashboard statistics.

**Query Parameters:**
- `period`: today | this_week | this_month | last_month | this_year | custom
- `start_date`: ISO date (for custom)
- `end_date`: ISO date (for custom)

**Response:**
```json
{
  "success": true,
  "data": {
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
      "revenue": { "value": 12.5, "trend": "up" },
      "sales": { "value": 8.2, "trend": "up" }
    }
  }
}
```

### GET /dashboard/chart
Get chart data for revenue visualization.

**Query Parameters:**
- `period`: this_month | last_month | etc.
- `type`: revenue | sales

**Response:**
```json
{
  "success": true,
  "data": {
    "labels": ["1", "5", "10", "15", "20", "24"],
    "datasets": [
      {
        "label": "Revenue",
        "data": [8500, 12000, 9800, 15600, 18200, 12450],
        "color": "#2563EB"
      }
    ]
  }
}
```

### GET /dashboard/top-items
Get top selling items.

**Query Parameters:**
- `period`: this_month
- `limit`: 5

---

## Catalogue Endpoints

### GET /catalogue/products
Get all products.

**Query Parameters:**
- `search`: Search query
- `category`: Filter by category
- `page`: Page number (default: 1)
- `limit`: Items per page (default: 20)

**Response:**
```json
{
  "success": true,
  "data": [
    {
      "id": "prd_001",
      "type": "PRODUCT",
      "name": "Samsung Galaxy M34 5G",
      "description": "6GB RAM, 128GB Storage...",
      "category": "Mobile",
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
      "createdAt": "2024-01-10T10:00:00.000Z",
      "updatedAt": "2024-10-20T14:30:00.000Z"
    }
  ],
  "pagination": { ... }
}
```

### GET /catalogue/products/:id
Get single product.

### POST /catalogue/products
Create new product.

### PUT /catalogue/products/:id
Update product.

### DELETE /catalogue/products/:id
Delete product.

---

### GET /catalogue/services
Get all services.

**Response:**
```json
{
  "success": true,
  "data": [
    {
      "id": "srv_001",
      "type": "SERVICE",
      "name": "Mobile Screen Replacement",
      "description": "Original display replacement...",
      "category": "Repair",
      "price": 2500,
      "minPrice": 1500,
      "maxPrice": 8000,
      "duration": "2-3 hours",
      "durationMinutes": 180,
      "sacCode": "998714",
      "taxRate": 18,
      "isActive": true,
      "requiresAppointment": false,
      "createdAt": "2024-01-10T10:00:00.000Z",
      "updatedAt": "2024-10-20T14:30:00.000Z"
    }
  ]
}
```

### POST /catalogue/services
Create new service.

### PUT /catalogue/services/:id
Update service.

### DELETE /catalogue/services/:id
Delete service.

---

## Clients Endpoints

### GET /clients
Get all clients.

**Query Parameters:**
- `search`: Search by name, phone, email
- `type`: all | individual | business
- `page`: Page number
- `limit`: Items per page

**Response:**
```json
{
  "success": true,
  "data": [
    {
      "id": "cli_001",
      "name": "Amit Patel",
      "businessName": null,
      "type": "individual",
      "phone": "+91 98123 45678",
      "email": "amit.patel@gmail.com",
      "gstin": null,
      "panNumber": null,
      "address": {
        "line1": "Flat 302, Shanti Apartments",
        "line2": "Andheri West",
        "city": "Mumbai",
        "state": "Maharashtra",
        "stateCode": "27",
        "pincode": "400058"
      },
      "totalOrders": 12,
      "totalSpent": 45680,
      "outstandingAmount": 0,
      "lastOrderDate": "2024-10-24T14:30:00.000Z",
      "tags": ["regular", "electronics"],
      "createdAt": "2024-01-15T10:00:00.000Z"
    }
  ]
}
```

### GET /clients/:id
Get single client with order history.

### POST /clients
Create new client.

### PUT /clients/:id
Update client.

### DELETE /clients/:id
Delete client.

---

## Orders Endpoints

### GET /orders
Get all orders.

**Query Parameters:**
- `status`: all | paid | pending | partial | unpaid
- `payment_method`: all | cash | upi | card | bank_transfer | credit
- `search`: Search by order ID, client name, items
- `start_date`: Filter from date
- `end_date`: Filter to date
- `page`: Page number
- `limit`: Items per page

**Response:**
```json
{
  "success": true,
  "data": [
    {
      "id": "ord_001",
      "invoiceNumber": "SE/24-25/1024",
      "orderDate": "2024-10-24T14:30:00.000Z",
      "client": {
        "id": "cli_001",
        "name": "Amit Patel",
        "phone": "+91 98123 45678",
        "gstin": null
      },
      "items": [
        {
          "id": "prd_008",
          "type": "PRODUCT",
          "name": "Mobile Back Cover",
          "quantity": 2,
          "price": 99,
          "discount": 0,
          "taxRate": 18,
          "subtotal": 198,
          "taxAmount": 35.64,
          "total": 233.64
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
      "createdAt": "2024-10-24T14:30:00.000Z"
    }
  ]
}
```

### GET /orders/:id
Get single order with full details.

### POST /orders
Create new order.

**Request:**
```json
{
  "clientId": "cli_001",
  "items": [
    {
      "itemId": "prd_008",
      "type": "PRODUCT",
      "quantity": 2,
      "price": 99,
      "discount": 0
    }
  ],
  "discount": 20,
  "paymentMethod": "UPI",
  "amountPaid": 450,
  "paymentDetails": {
    "upiId": "amit@paytm",
    "transactionId": "PTM1234567890"
  },
  "notes": null
}
```

### PUT /orders/:id
Update order.

### PUT /orders/:id/status
Update order payment status.

**Request:**
```json
{
  "status": "PAID",
  "amountPaid": 1750,
  "paymentMethod": "CASH"
}
```

### DELETE /orders/:id
Delete/cancel order.

---

## Indian-Specific Considerations

### GST Calculation
- **Intrastate** (same state): Split into CGST (half) + SGST (half)
- **Interstate** (different states): Full amount as IGST
- Determine by comparing seller's state code (from GSTIN) with buyer's state code

### Invoice Numbering
Format: `{PREFIX}/{FY}/{NUMBER}`
Example: `SE/24-25/1024`
- PREFIX: Business-specific (2-4 chars)
- FY: Financial year (Apr-Mar)
- NUMBER: Auto-increment, padded to 4 digits

### Currency
- Always store amounts in paise (integer) or as decimal with 2 places
- Display with Indian grouping: ₹1,23,456.78

### State Codes
Use 2-digit codes as per GST (01-38). Reference: `app_constants.dart`

---

## Database Schema Suggestions

### Users Table
```sql
- id (UUID)
- email (unique)
- password_hash
- owner_name
- business_name
- business_type
- phone
- gstin
- pan_number
- address_json
- bank_details_json
- invoice_prefix
- created_at
- updated_at
```

### Products Table
```sql
- id (UUID)
- user_id (FK)
- name
- description
- category
- price (decimal)
- mrp (decimal)
- cost_price (decimal)
- stock (int)
- low_stock_threshold (int)
- unit
- sku
- barcode
- hsn_code
- tax_rate (int)
- brand
- is_active (bool)
- created_at
- updated_at
```

### Orders Table
```sql
- id (UUID)
- user_id (FK)
- client_id (FK)
- invoice_number (unique per user)
- order_date
- subtotal (decimal)
- discount_amount (decimal)
- cgst (decimal)
- sgst (decimal)
- igst (decimal)
- grand_total (decimal)
- amount_paid (decimal)
- payment_method
- payment_details_json
- status
- notes
- created_at
- updated_at
```

---

## Mock Data Files Reference

The Flutter app includes these mock data files that mirror the expected API responses:

- `lib/data/mock/mock_users.dart` - User profiles
- `lib/data/mock/mock_clients.dart` - Customer data
- `lib/data/mock/mock_products.dart` - Product catalogue
- `lib/data/mock/mock_services.dart` - Service catalogue
- `lib/data/mock/mock_orders.dart` - Order/invoice data
- `lib/data/mock/mock_dashboard.dart` - Analytics data

These files contain complete Indian-style mock data that can be used as reference for API development and testing.

---

## Contact

For questions about the API contract, contact the Flutter development team.
