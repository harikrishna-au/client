import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../config/theme/app_colors.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../data/models/dashboard_model.dart';
import '../../providers/dashboard_provider.dart';
import '../../providers/orders_provider.dart';
import 'widgets/order_card.dart';

class OrdersScreen extends ConsumerStatefulWidget {
  const OrdersScreen({super.key});

  @override
  ConsumerState<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends ConsumerState<OrdersScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(ordersProvider);
    final controller = ref.read(ordersProvider.notifier);
    final dashboardState = ref.watch(dashboardProvider);
    final dashboardController = ref.read(dashboardProvider.notifier);
    final stats = dashboardState.stats;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text(
          'Orders History',
          style: GoogleFonts.inter(
            fontWeight: FontWeight.w700,
            fontSize: 22,
            color: AppColors.textPrimary,
          ),
        ),
        centerTitle: false,
        backgroundColor: const Color(0xFFF8FAFC),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Analytics Summary Section
          _buildAnalyticsSummary(
            stats: stats,
            selectedPeriod: dashboardState.selectedPeriod,
            onPeriodChanged: dashboardController.updatePeriod,
            isLoading: dashboardState.isLoading,
          ),
          // Search Bar
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 16),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: TextField(
                controller: _searchController,
                onChanged: controller.search,
                style: GoogleFonts.inter(
                    fontSize: 15, color: const Color(0xFF0F172A)),
                decoration: InputDecoration(
                  hintText: 'Search by ID, client, or items...',
                  hintStyle: GoogleFonts.inter(color: Colors.grey[400]),
                  border: InputBorder.none,
                  prefixIcon:
                      const Icon(Icons.search, color: Color(0xFF94A3B8)),
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ),

          // Filters
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 16),
            child: Row(
              children: [
                _FilterChip(
                  label: 'All',
                  isSelected: state.selectedFilter == OrderFilter.all,
                  onTap: () => controller.setFilter(OrderFilter.all),
                ),
                const SizedBox(width: 12),
                _FilterChip(
                  label: 'Cash',
                  icon: Icons.payments_outlined,
                  color: Colors.green,
                  isSelected: state.selectedFilter == OrderFilter.cash,
                  onTap: () => controller.setFilter(OrderFilter.cash),
                ),
                const SizedBox(width: 12),
                _FilterChip(
                  label: 'UPI',
                  icon: Icons.account_balance_wallet_outlined,
                  color: Colors.blue,
                  isSelected: state.selectedFilter == OrderFilter.upi,
                  onTap: () => controller.setFilter(OrderFilter.upi),
                ),
                const SizedBox(width: 12),
                _FilterChip(
                  label: 'Pending',
                  icon: Icons.schedule_rounded,
                  color: Colors.orange,
                  isSelected: state.selectedFilter == OrderFilter.pending,
                  onTap: () => controller.setFilter(OrderFilter.pending),
                ),
              ],
            ),
          ),

          // List
          Expanded(
            child: state.isLoading
                ? const Center(child: CircularProgressIndicator())
                : state.filteredOrders.isEmpty
                    ? Center(
                        child: Text(
                          'No orders found',
                          style:
                              GoogleFonts.inter(color: AppColors.textSecondary),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
                        itemCount: state.filteredOrders.length,
                        itemBuilder: (context, index) {
                          final order = state.filteredOrders[index];
                          return OrderCard(
                            order: order,
                            onTap: () {
                              // Navigate to details if needed
                            },
                          )
                              .animate()
                              .fadeIn(duration: 300.ms, delay: (index * 50).ms)
                              .slideY(begin: 0.1, end: 0);
                        },
                      ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/new'),
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add, color: Colors.white),
        label: Text(
          'NEW ORDER',
          style: GoogleFonts.inter(
              fontWeight: FontWeight.w600, color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildAnalyticsSummary({
    required DashboardStats? stats,
    required String selectedPeriod,
    required Function(String) onPeriodChanged,
    required bool isLoading,
  }) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF1E293B),
            Color(0xFF334155),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1E293B).withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Period Chips
          Row(
            children: [
              _buildPeriodChip(
                label: 'This Month',
                isSelected: selectedPeriod == 'this_month',
                onTap: () => onPeriodChanged('this_month'),
              ),
              const SizedBox(width: 8),
              _buildPeriodChip(
                label: 'Last Month',
                isSelected: selectedPeriod == 'last_month',
                onTap: () => onPeriodChanged('last_month'),
              ),
            ],
          ),
          const SizedBox(height: 16),

          if (isLoading)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              ),
            )
          else if (stats != null)
            Row(
              children: [
                // Revenue - Primary metric
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            stats.comparison.revenue.trend == 'up'
                                ? Icons.trending_up_rounded
                                : Icons.trending_down_rounded,
                            color: const Color(0xFF4ADE80),
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${stats.comparison.revenue.trend == 'up' ? '+' : ''}${stats.comparison.revenue.value.toStringAsFixed(1)}%',
                            style: GoogleFonts.inter(
                              color: const Color(0xFF4ADE80),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        CurrencyFormatter.format(stats.totalRevenue),
                        style: GoogleFonts.inter(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Revenue',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: Colors.white60,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 1,
                  height: 50,
                  color: Colors.white24,
                ),
                // Sales Count
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        '${stats.totalSales}',
                        style: GoogleFonts.inter(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Sales',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: Colors.white60,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 1,
                  height: 50,
                  color: Colors.white24,
                ),
                // Avg Order Value
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        CurrencyFormatter.formatCompact(stats.avgOrderValue),
                        style: GoogleFonts.inter(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Avg Value',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: Colors.white60,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
    ).animate().fadeIn(duration: 300.ms).slideY(begin: -0.1, end: 0);
  }

  Widget _buildPeriodChip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: isSelected ? const Color(0xFF1E293B) : Colors.white70,
          ),
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final IconData? icon;
  final Color? color;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    this.icon,
    this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color getBgColor() {
      if (isSelected) return AppColors.primary;
      if (color != null) return color!.withOpacity(0.1);
      return Colors.white;
    }

    Color getTextColor() {
      if (isSelected) return Colors.white;
      if (color != null)
        return color!.withOpacity(
            1.0); // Darker shade would be better but simple col is ok
      return AppColors.textPrimary;
    }

    // For icon color, if selected white, else color
    Color getIconColor() {
      if (isSelected) return Colors.white;
      return color ?? AppColors.textSecondary;
    }

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: getBgColor(),
          borderRadius: BorderRadius.circular(20),
          border: isSelected || color != null
              ? null // No border for colored chips
              : Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 16, color: getIconColor()),
              const SizedBox(width: 8),
            ],
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: getTextColor(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
