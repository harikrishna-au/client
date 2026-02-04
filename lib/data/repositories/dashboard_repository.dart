import '../models/dashboard_model.dart';
import '../mock/mock_dashboard.dart';
// import '../mock/mock_products.dart'; // for top items if needed

abstract class DashboardRepository {
  Future<DashboardStats> getStats({String period = 'this_month'});
  Future<RevenueChartData> getRevenueChart({String period = 'this_month'});
}

class MockDashboardRepository implements DashboardRepository {
  @override
  Future<DashboardStats> getStats({String period = 'this_month'}) async {
    await Future.delayed(const Duration(milliseconds: 800));
    return MockDashboard.stats;
  }

  @override
  Future<RevenueChartData> getRevenueChart(
      {String period = 'this_month'}) async {
    await Future.delayed(const Duration(milliseconds: 800));
    return MockDashboard.chartData;
  }
}
