import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';

import '../../../config/theme/app_colors.dart';
import '../../../data/models/product_model.dart';
import '../../providers/catalogue_provider.dart';
import '../../widgets/delete_confirmation_sheet.dart';
import 'widgets/catalogue_item_card.dart';

class CatalogueScreen extends ConsumerWidget {
  const CatalogueScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(catalogueProvider);
    final controller = ref.read(catalogueProvider.notifier);

    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9), // Slate 100
      appBar: AppBar(
        title: Text(
          'Catalogue',
          style: GoogleFonts.inter(
            fontWeight: FontWeight.w700,
            fontSize: 24,
            color: AppColors.textPrimary,
          ),
        ),
        centerTitle: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon:
                const Icon(Icons.search_rounded, color: AppColors.textPrimary),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.filter_list_rounded,
                color: AppColors.textPrimary),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          // Segment Controller
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: _SegmentController(
              selectedType: state.filterType,
              onChanged: controller.setFilter,
            ),
          ),

          // List
          Expanded(
            child: state.isLoading && state.items.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(
                        20, 10, 20, 100), // Bottom pad for FAB
                    itemCount: state.items.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      final item = state.items[index];
                      return CatalogueItemCard(
                        item: item,
                        onEdit: () =>
                            context.go('/settings/catalogue/edit/${item.id}'),
                        onDelete: () {
                          DeleteConfirmationSheet.show(
                            context,
                            onConfirm: () => controller.deleteItem(item.id),
                          );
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
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/settings/catalogue/add'),
        backgroundColor: AppColors.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      // Note: Bottom Navigation is part of the shell in real app, omitted here as per MVP flow
    );
  }
}

class _SegmentController extends StatelessWidget {
  final ItemType? selectedType;
  final ValueChanged<ItemType?> onChanged;

  const _SegmentController({
    required this.selectedType,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 44, // Slightly taller
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(100), // Pill shape based on prompt
      ),
      child: Row(
        children: [
          _SegmentTab(
            label: 'All',
            isSelected: selectedType == null,
            onTap: () => onChanged(null),
          ),
          _SegmentTab(
            label: 'Products',
            isSelected: selectedType == ItemType.PRODUCT,
            onTap: () => onChanged(ItemType.PRODUCT),
          ),
          _SegmentTab(
            label: 'Services',
            isSelected: selectedType == ItemType.SERVICE,
            onTap: () => onChanged(ItemType.SERVICE),
          ),
        ],
      ),
    );
  }
}

class _SegmentTab extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _SegmentTab({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(100),
          ),
          alignment: Alignment.center,
          child: Text(
            label.toUpperCase(),
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w600,
              fontSize: 12,
              color: isSelected ? Colors.white : AppColors.textSecondary,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ),
    );
  }
}
