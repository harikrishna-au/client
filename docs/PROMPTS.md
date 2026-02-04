# BillKaro - Indian Billing App | Flutter MVP Prompts

## 🚀 Master Setup Prompt (USE THIS FIRST)

```
You are building "BillKaro" - a modern SaaS-style billing and invoicing app for Indian small businesses, retail stores, and service providers using Flutter.

## Project Architecture (Backend-Ready)

lib/
├── main.dart
├── config/
│   ├── app_config.dart          # Environment configs
│   ├── api_config.dart          # API base URLs (mock for now)
│   └── theme/
│       ├── app_theme.dart
│       ├── app_colors.dart
│       └── app_typography.dart
├── core/
│   ├── constants/
│   │   └── app_constants.dart
│   ├── utils/
│   │   ├── currency_formatter.dart  # Indian ₹ formatting
│   │   ├── date_formatter.dart      # DD MMM YYYY format
│   │   └── validators.dart
│   └── extensions/
│       └── string_extensions.dart
├── data/
│   ├── models/                  # Data classes (JSON serializable)
│   │   ├── user_model.dart
│   │   ├── client_model.dart
│   │   ├── product_model.dart
│   │   ├── service_model.dart
│   │   ├── order_model.dart
│   │   └── invoice_model.dart
│   ├── repositories/            # Abstract + Implementation
│   │   ├── auth_repository.dart
│   │   ├── client_repository.dart
│   │   ├── catalogue_repository.dart
│   │   └── order_repository.dart
│   ├── datasources/
│   │   ├── local/
│   │   │   └── mock_data_source.dart   # Uses mock JSON
│   │   └── remote/
│   │       └── api_data_source.dart    # Future API calls
│   └── mock/                    # All mock data JSON files
│       ├── mock_users.dart
│       ├── mock_clients.dart
│       ├── mock_products.dart
│       ├── mock_services.dart
│       ├── mock_orders.dart
│       └── mock_dashboard.dart
├── domain/
│   ├── entities/               # Business logic entities
│   └── usecases/               # Business logic
├── presentation/
│   ├── screens/
│   │   ├── auth/
│   │   ├── dashboard/
│   │   ├── catalogue/
│   │   ├── orders/
│   │   ├── clients/
│   │   └── settings/
│   ├── widgets/
│   │   ├── common/
│   │   └── specific/
│   └── providers/              # State management (Riverpod/Provider)
└── services/
    ├── api_service.dart        # HTTP client wrapper
    └── storage_service.dart    # Local storage

## Design System
Primary Blue: #2563EB
Success Green: #10B981  
Warning Orange: #F59E0B
Error Red: #EF4444
Background: #F8FAFC
Card: #FFFFFF
Text Primary: #1E293B
Text Secondary: #64748B
Border Radius: 12 (cards), 8 (inputs), 24 (buttons full), 8 (buttons small)

## Indian Localization Rules
- Currency: ₹ with Indian grouping (1,00,000)
- GST: CGST + SGST (intrastate) or IGST (interstate)
- Date: DD MMM YYYY (24 Oct 2024)
- Time: 12-hour (02:30 PM)
- Phone: +91 XXXXX XXXXX
- GSTIN: 2-digit state + 10-char PAN + 1 + Z + checksum

## Key Dependencies
flutter_riverpod: ^2.4.0
go_router: ^12.0.0
dio: ^5.3.0
json_annotation: ^4.8.1
intl: ^0.18.0
flutter_svg: ^2.0.7
cached_network_image: ^3.3.0

## Repository Pattern for Backend Ready
Each repository has:
1. Abstract class defining methods
2. MockRepository using local mock data
3. ApiRepository (stub) for future API integration
4. Easy swap via dependency injection

Example:
abstract class OrderRepository {
  Future<List<Order>> getOrders();
  Future<Order> createOrder(Order order);
}

class MockOrderRepository implements OrderRepository { ... }
class ApiOrderRepository implements OrderRepository { ... } // Future
```

---

## Screen-by-Screen Prompts

### Screen 1: Login Screen

```
Create the Login screen for BillKaro Flutter app.

## File: lib/presentation/screens/auth/login_screen.dart

## Requirements
- Centered card layout on light background (#F8FAFC)
- App logo/icon at top (use placeholder Icon)
- "Welcome Back" heading (24sp, bold)
- Subtitle: "Log in to manage your business billing" (14sp, #64748B)
- Email TextField with "name@business.com" hint
- Password TextField with visibility toggle
- "Forgot Password?" link (right aligned, #2563EB)
- Full-width "Login" button (height: 56, radius: 12)
- Loading state with CircularProgressIndicator

## Use Mock Data From
lib/data/mock/mock_users.dart

## Behavior
- Validate email format
- Mock auth: accept any email + password "demo123"
- Show SnackBar on error
- Navigate to Dashboard on success
- Use AuthRepository for login logic

## State Management
Use Riverpod with:
- authStateProvider
- loginControllerProvider
```

---

### Screen 2: Dashboard / Sales Report

```
Create the Sales Report Dashboard for BillKaro Flutter app.

## Files
- lib/presentation/screens/dashboard/dashboard_screen.dart
- lib/presentation/screens/dashboard/widgets/revenue_chart_card.dart
- lib/presentation/screens/dashboard/widgets/stat_card.dart
- lib/presentation/screens/dashboard/widgets/top_selling_item_tile.dart

## Requirements
- AppBar: Back arrow, "Sales Report" title, Share icon
- Filter chips row: "This Month" (selected), "Last Month", "Custom"
- Revenue chart card with gradient background (#1E293B to #334155)
- Show percentage change with arrow icon
- Large revenue display with Indian formatting
- Two stat cards in Row: Total Sales, Avg. Value
- "Top Selling Items" section header with "View All"
- List of top items with icon, name, subtitle, revenue, sold count

## Use Mock Data From
lib/data/mock/mock_dashboard.dart

## Indian Formatting
- ₹2,45,280.00 (use CurrencyFormatter utility)
- +12.5% with green color and trending_up icon
- "82 SOLD" in uppercase, muted

## Repository
DashboardRepository.getSalesReport(period: 'this_month')
```

---

### Screen 3: Catalogue Screen

```
Create the Catalogue screen for BillKaro Flutter app.

## Files
- lib/presentation/screens/catalogue/catalogue_screen.dart
- lib/presentation/screens/catalogue/widgets/catalogue_item_card.dart
- lib/presentation/widgets/common/filter_chip_row.dart

## Requirements
- AppBar: "Catalogue" title, Search icon, Filter icon
- Filter tabs: "ALL", "PRODUCTS", "SERVICES"
- ListView of catalogue items
- Each card shows:
  - Category icon (boxed, light blue bg)
  - Item name (16sp, bold)
  - Type badge: PRODUCT (blue) / SERVICE (purple)
  - Price in blue (₹ formatted)
  - Stock or Duration info
  - Edit & Delete action buttons
- FAB with + icon (bottom right)
- Bottom Navigation Bar: Home, Invoices, Catalogue*, Clients, Settings

## Use Mock Data From
lib/data/mock/mock_products.dart
lib/data/mock/mock_services.dart

## Repository
CatalogueRepository.getItems(filter: CatalogueFilter.all)
CatalogueRepository.deleteItem(id)

## Interactions
- Tap card → Navigate to ManageItemScreen(id)
- FAB → Navigate to ManageItemScreen(null) for new item
- Delete shows confirmation dialog
```

---

### Screen 4: Manage Item Screen

```
Create the Manage Item (Add/Edit) screen for BillKaro Flutter app.

## File: lib/presentation/screens/catalogue/manage_item_screen.dart

## Requirements
- AppBar: Back arrow, "Manage Item" title
- Segmented control toggle: Product | Service
- Form fields:
  - Item Name (TextFormField, required)
  - Description (multiline, 3 lines)
  - Price (₹ prefix, number keyboard)
  - Stock Quantity (Products) OR Duration (Services)
  - Category (Dropdown)
  - HSN/SAC Code (optional)
  - Tax Rate (Dropdown: 0%, 5%, 12%, 18%, 28%)
- "Save Item" button (full width, bottom)
- Form validation with error messages

## Category Options
Products: Electronics, Mobile, Accessories, Appliances, Computer, Clothing, Grocery, Medicine, Hardware, Other
Services: Repair, Installation, Maintenance, Consultation, Design, Delivery, Training, Other

## Repository
CatalogueRepository.createItem(item)
CatalogueRepository.updateItem(id, item)

## Behavior
- Edit mode: Pre-fill form from passed item
- Toggle changes visible fields
- Unsaved changes → Show discard dialog on back
- Save → Loading → Success toast → Pop
```

---

### Screen 5: Orders History Screen

```
Create the Orders History screen for BillKaro Flutter app.

## Files
- lib/presentation/screens/orders/orders_screen.dart
- lib/presentation/screens/orders/widgets/order_card.dart

## Requirements
- AppBar: Menu icon, "Orders History", Notification bell, Profile avatar
- Search bar with hint "Search by ID, client, or items..."
- Horizontal scroll filter chips: All, Cash, UPI, Card, Pending
- ListView of order cards showing:
  - Order ID (#1024 format)
  - Payment badge (UPI blue, CASH green, CARD purple)
  - Date & Time
  - Amount (large, right side)
  - Status badge (PAID green, PENDING orange, UNPAID red)
  - Item thumbnail, summary text, client name
  - Chevron right icon
- "+ NEW ORDER" button (bottom center, pill shape)
- Bottom Navigation: Home, Orders*, Clients, Settings

## Use Mock Data From
lib/data/mock/mock_orders.dart

## Repository
OrderRepository.getOrders(filter: OrderFilter)
OrderRepository.searchOrders(query)

## Interactions
- Tap card → Order detail screen
- Pull to refresh
- Search with debounce
- Filter updates list
```

---

### Screen 6: Create Order Screen

```
Create the New Order screen for BillKaro Flutter app.

## File: lib/presentation/screens/orders/create_order_screen.dart

## Requirements
- AppBar: Back, "New Order", "Save Draft" text button
- Client Section:
  - "Select Client" searchable dropdown
  - Selected client card with name, phone
  - "+ Add New Client" option
- Items Section:
  - "Add Items" button opens bottom sheet
  - List of added items: name, qty stepper, price, subtotal
  - Swipe to delete item
- Price Breakdown Card:
  - Subtotal
  - Discount (tap to add)
  - CGST (9%)
  - SGST (9%)
  - Divider
  - Grand Total (bold, large)
- Payment Section:
  - Payment method chips: Cash, UPI, Card, Credit
  - Amount Received field
  - Change to Return (calculated)
- Notes field (optional, expandable)
- "Create Invoice" button (full width, bottom)

## Use Mock Data From
lib/data/mock/mock_clients.dart
lib/data/mock/mock_products.dart
lib/data/mock/mock_services.dart

## Repository
OrderRepository.createOrder(order)
ClientRepository.getClients()
CatalogueRepository.getItems()

## Calculations (Real-time)
subtotal = sum(item.price * item.qty)
cgst = subtotal * 0.09
sgst = subtotal * 0.09
total = subtotal + cgst + sgst - discount
change = amountReceived - total
```

---

## Backend Developer Handoff Notes

When backend is ready:
1. Create ApiDataSource implementing same interface as MockDataSource
2. Update repository providers to use ApiRepository
3. Mock data files can be used for API response contracts
4. All models already have toJson/fromJson
5. Error handling follows same pattern (Result type or exceptions)

API Endpoints Expected:
POST /auth/login
GET  /dashboard/stats?period=this_month
GET  /catalogue?type=all|product|service
POST /catalogue
PUT  /catalogue/:id
DELETE /catalogue/:id
GET  /orders?status=all|paid|pending
POST /orders
GET  /orders/:id
GET  /clients
POST /clients
```
