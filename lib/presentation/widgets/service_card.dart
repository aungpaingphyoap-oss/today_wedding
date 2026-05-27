import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/service_model.dart';
import '../providers/package_builder_provider.dart';

class ServiceCard extends ConsumerWidget {
  final ServiceModel service;
  final bool showAddButton;

  const ServiceCard({
    super.key,
    required this.service,
    this.showAddButton = true,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isSelected = ref
        .watch(packageBuilderProvider)
        .selectedServiceIds
        .contains(service.id);

    return GestureDetector(
      onTap: () => context.go('/service/${service.id}'),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? AppColors.primary : AppColors.divider,
              width: isSelected ? 1.5 : 0.5,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.cardShadow,
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildImagePlaceholder(),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildCategoryChip(context),
                    const SizedBox(height: 12),
                    _buildTitle(context),
                    const SizedBox(height: 8),
                    _buildDescription(context),
                    const SizedBox(height: 16),
                    _buildPriceRow(context, ref, isSelected),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: _getCategoryColor().withValues(alpha: 0.08),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Stack(
        children: [
          Center(
            child: Icon(
              _getCategoryIcon(),
              size: 48,
              color: _getCategoryColor().withValues(alpha: 0.3),
            ),
          ),
          if (service.isPopular)
            Positioned(
              top: 12,
              left: 12,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.gold,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.star, size: 14, color: Colors.white),
                    SizedBox(width: 4),
                    Text(
                      'Popular',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (service.discountPrice != null)
            Positioned(
              top: 12,
              right: 12,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.error,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Save \$${(service.price - service.discountPrice!).toStringAsFixed(0)}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _getCategoryColor().withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        service.category.label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: _getCategoryColor(),
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Text(
      service.name,
      style: Theme.of(context).textTheme.titleMedium,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildDescription(BuildContext context) {
    return Text(
      service.description,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1.5),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildPriceRow(BuildContext context, WidgetRef ref, bool isSelected) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (service.discountPrice != null)
                Text(
                  '\$${service.price.toStringAsFixed(0)}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        decoration: TextDecoration.lineThrough,
                        color: AppColors.onSurfaceVariant,
                      ),
                ),
              Text(
                '\$${service.effectivePrice.toStringAsFixed(0)}',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ],
          ),
        ),
        if (showAddButton)
          _AddToPackageButton(
            isSelected: isSelected,
            onTap: () =>
                ref.read(packageBuilderProvider.notifier).toggleService(service.id),
          ),
      ],
    );
  }

  Color _getCategoryColor() {
    return switch (service.category) {
      ServiceCategory.makeupAndHair => AppColors.accent,
      ServiceCategory.weddingCostumes => AppColors.primary,
      ServiceCategory.photoAndVideo => AppColors.secondary,
    };
  }

  IconData _getCategoryIcon() {
    return switch (service.category) {
      ServiceCategory.makeupAndHair => Icons.face_retouching_natural,
      ServiceCategory.weddingCostumes => Icons.checkroom,
      ServiceCategory.photoAndVideo => Icons.camera_alt_outlined,
    };
  }
}

class _AddToPackageButton extends StatefulWidget {
  final bool isSelected;
  final VoidCallback onTap;

  const _AddToPackageButton({required this.isSelected, required this.onTap});

  @override
  State<_AddToPackageButton> createState() => _AddToPackageButtonState();
}

class _AddToPackageButtonState extends State<_AddToPackageButton> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: widget.isSelected
                ? AppColors.primary
                : _hovering
                    ? AppColors.surfaceVariant
                    : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: widget.isSelected ? AppColors.primary : AppColors.divider,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.isSelected ? Icons.check : Icons.add,
                size: 16,
                color: widget.isSelected ? Colors.white : AppColors.onSurface,
              ),
              const SizedBox(width: 4),
              Text(
                widget.isSelected ? 'Added' : 'Add',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color:
                      widget.isSelected ? Colors.white : AppColors.onSurface,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
