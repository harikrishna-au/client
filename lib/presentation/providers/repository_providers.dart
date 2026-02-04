import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/repositories/client_repository.dart';
import '../../data/repositories/catalogue_repository.dart';
import '../../data/repositories/dashboard_repository.dart';
import '../../data/repositories/order_repository.dart';

// Repositories
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return MockAuthRepository();
});

final clientRepositoryProvider = Provider<ClientRepository>((ref) {
  return MockClientRepository();
});

final catalogueRepositoryProvider = Provider<CatalogueRepository>((ref) {
  return MockCatalogueRepository();
});

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return MockDashboardRepository();
});

final orderRepositoryProvider = Provider<OrderRepository>((ref) {
  return MockOrderRepository();
});
