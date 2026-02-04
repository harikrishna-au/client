import '../models/dashboard_model.dart';
// import 'package:flutter/material.dart'; // Colors

class MockDashboard {
  static final DashboardStats stats = DashboardStats(
    period: 'this_month',
    startDate: DateTime(2024, 10, 01),
    endDate: DateTime(2024, 10, 31),
    totalRevenue: 245280,
    totalSales: 342,
    avgOrderValue: 717.31,
    itemsSold: 1250,
    newClients: 18,
    pendingPayments: 71000,
    comparison: StatComparison(
      revenue: StatTrend(value: 12.5, trend: 'up'),
      sales: StatTrend(value: 8.2, trend: 'up'),
    ),
  );

  static final RevenueChartData chartData = RevenueChartData(
    labels: ['1', '5', '10', '15', '20', '24'],
    datasets: [
      ChartDataset(
        label: 'Revenue',
        data: [8500, 12000, 9800, 15600, 18200, 12450],
        color: '#2563EB',
      ),
    ],
  );
}
