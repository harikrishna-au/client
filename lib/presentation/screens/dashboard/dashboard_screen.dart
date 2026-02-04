import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
// import 'package:cupertino_icons/cupertino_icons.dart';

import '../../../config/theme/app_colors.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../providers/dashboard_provider.dart';
import 'widgets/revenue_chart_card.dart';
import 'widgets/stat_card.dart';
import 'widgets/top_selling_item_tile.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dashboardProvider);
    final stats = state.stats;

    // Loading state is simple for now, can be improved with skeletons
    if (state.isLoading || stats == null) {
      return const Scaffold(
        body:
            Center(child: CircularProgressIndicator(color: AppColors.primary)),
      );
    }

    // Icons mapping for top items (Mock logic as data doesn't return icons yet)
    // We can randomize or select based on category in future.
    final _itemIcons = [
      {
        'icon': Icons.description_rounded,
        'color': Color(0xFF2563EB),
        'bg': Color(0xFFEFF6FF)
      },
      {
        'icon': Icons.local_mall_rounded,
        'color': Color(0xFF2563EB),
        'bg': Color(0xFFEFF6FF)
      }, // Should be code icon
      {
        'icon': Icons.headset_mic_rounded,
        'color': Color(0xFF2563EB),
        'bg': Color(0xFFEFF6FF)
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed:
              () {}, // No back action on root usually, but keeping visuals
        ),
        title: Text(
          'Sales Report',
          style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_rounded),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(dashboardProvider.notifier).refreshData(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Filter Chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _FilterChip(
                      label: 'This Month',
                      isSelected: state.selectedPeriod == 'this_month',
                      onTap: () => ref
                          .read(dashboardProvider.notifier)
                          .updatePeriod('this_month'),
                    ),
                    const SizedBox(width: 12),
                    _FilterChip(
                      label: 'Last Month',
                      isSelected: state.selectedPeriod == 'last_month',
                      onTap: () => ref
                          .read(dashboardProvider.notifier)
                          .updatePeriod('last_month'),
                    ),
                    const SizedBox(width: 12),
                    _FilterChip(
                      label: 'Custom',
                      isSelected: state.selectedPeriod == 'custom',
                      onTap: () {},
                    ),
                  ],
                ),
              ).animate().fadeIn().slideX(begin: 0.1, end: 0),

              const SizedBox(height: 24),

              // Revenue Card
              if (state.chartData != null)
                RevenueChartCard(stats: stats, chartData: state.chartData!)
                    .animate()
                    .fadeIn(delay: 200.ms)
                    .slideY(begin: 0.1, end: 0),

              const SizedBox(height: 24),

              // Stats Row
              Row(
                children: [
                  StatCard(
                    title: 'Total Sales',
                    value: stats.totalSales.toString(),
                    icon: Icons.shopping_bag_outlined,
                    iconBgColor: Color(0xFFEFF6FF),
                    iconColor: AppColors.primary,
                  ),
                  const SizedBox(width: 16),
                  StatCard(
                    title: 'Avg. Value',
                    value: CurrencyFormatter.format(stats.avgOrderValue),
                    icon: Icons.payments_outlined,
                    iconBgColor: Color(0xFFEFF6FF),
                    iconColor: AppColors
                        .primary, // Using primary blue as per design consistency
                  ),
                ],
              ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1, end: 0),

              const SizedBox(height: 32),

              // Top Selling List
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Top Selling Items',
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'View All',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ).animate().fadeIn(delay: 600.ms),

              const SizedBox(height: 12),

              // Hardcoded list logic using Mock Data for demo visual
              // Ideally this comes from provider/repo
              ...List.generate(3, (index) {
                // Mocking list content based on the design image
                final titles = [
                  'Premium Plan',
                  'API Integration',
                  'Priority Support'
                ];
                final subtitles = [
                  'Annual Subscription',
                  'Developer Service',
                  'Monthly Add-on'
                ];
                final amounts = ['₹12,450', '₹8,920', '₹5,600'];
                final solds = [82, 45, 112];
                final iconData = _itemIcons[index % _itemIcons.length];

                return TopSellingItemTile(
                  title: titles[index],
                  subtitle: subtitles[index],
                  amount: amounts[index],
                  soldCount: solds[index],
                  icon: iconData['icon'] as IconData,
                  iconColor: iconData['color'] as Color,
                  iconBgColor: iconData['bg'] as Color,
                ).animate().fadeIn(delay: (650 + index * 100).ms).slideX();
              }),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: GoogleFonts.inter(
                color: isSelected ? Colors.white : AppColors.textPrimary,
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
            if (isSelected) ...[
              const SizedBox(width: 4),
              const Icon(Icons.keyboard_arrow_down_rounded,
                  size: 16, color: Colors.white),
            ] else if (label != 'Custom') ...[
              const SizedBox(width: 4),
              Icon(Icons.keyboard_arrow_down_rounded,
                  size: 16, color: AppColors.textSecondary),
            ]
          ],
        ),
      ),
    );
  }
}
