import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/service_model.dart';
import '../../providers/package_builder_provider.dart';
import '../../providers/service_provider.dart';
import '../../widgets/footer.dart';
import '../../widgets/nav_bar.dart';
import '../../widgets/responsive_layout.dart';

class PackageBuilderScreen extends ConsumerWidget {
  const PackageBuilderScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isMobile = ResponsiveLayout.isMobile(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const NavBar(),
            const SizedBox(height: 40),
            ResponsiveLayout(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Custom Package Builder',
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Toggle services to build your perfect wedding package',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: 40),
                  if (isMobile)
                    _buildMobileLayout(context, ref)
                  else
                    _buildDesktopLayout(context, ref),
                  const SizedBox(height: 80),
                ],
              ),
            ),
            const Footer(),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context, WidgetRef ref) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 3,
          child: _ServiceToggleList(),
        ),
        const SizedBox(width: 32),
        Expanded(
          flex: 2,
          child: _PackageSummary(),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        _PackageSummary(),
        const SizedBox(height: 32),
        _ServiceToggleList(),
      ],
    );
  }
}

class _ServiceToggleList extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: ServiceCategory.values.map((category) {
        final services = ref.watch(servicesByCategoryProvider(category));
        return _CategorySection(category: category, services: services);
      }).toList(),
    );
  }
}

class _CategorySection extends StatelessWidget {
  final ServiceCategory category;
  final List<ServiceModel> services;

  const _CategorySection({
    required this.category,
    required this.services,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              _getCategoryIcon(category),
              size: 20,
              color: _getCategoryColor(category),
            ),
            const SizedBox(width: 10),
            Text(
              category.label,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          category.description,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 16),
        ...services.map((service) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _ServiceToggleTile(service: service),
            )),
        const SizedBox(height: 24),
      ],
    );
  }

  Color _getCategoryColor(ServiceCategory category) {
    return switch (category) {
      ServiceCategory.makeupAndHair => AppColors.accent,
      ServiceCategory.weddingCostumes => AppColors.primary,
      ServiceCategory.photoAndVideo => AppColors.secondary,
    };
  }

  IconData _getCategoryIcon(ServiceCategory category) {
    return switch (category) {
      ServiceCategory.makeupAndHair => Icons.face_retouching_natural,
      ServiceCategory.weddingCostumes => Icons.checkroom,
      ServiceCategory.photoAndVideo => Icons.camera_alt_outlined,
    };
  }
}

class _ServiceToggleTile extends ConsumerWidget {
  final ServiceModel service;

  const _ServiceToggleTile({required this.service});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isSelected = ref
        .watch(packageBuilderProvider)
        .selectedServiceIds
        .contains(service.id);

    return GestureDetector(
      onTap: () =>
          ref.read(packageBuilderProvider.notifier).toggleService(service.id),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primary.withValues(alpha: 0.04)
                : Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isSelected ? AppColors.primary : AppColors.divider,
              width: isSelected ? 1.5 : 0.5,
            ),
          ),
          child: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: isSelected
                    ? const Icon(Icons.check, size: 16, color: Colors.white)
                    : null,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            service.name,
                            style:
                                Theme.of(context).textTheme.titleSmall,
                          ),
                        ),
                        if (service.discountPrice != null) ...[
                          Text(
                            '\$${service.price.toStringAsFixed(0)}',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                  decoration: TextDecoration.lineThrough,
                                  color: AppColors.onSurfaceVariant,
                                ),
                          ),
                          const SizedBox(width: 8),
                        ],
                        Text(
                          '\$${service.effectivePrice.toStringAsFixed(0)}',
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(color: AppColors.primary),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      service.description,
                      style: Theme.of(context).textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PackageSummary extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedServices = ref.watch(selectedServicesProvider);
    final totalPrice = ref.watch(packageTotalPriceProvider);
    final itemCount = ref.watch(packageItemCountProvider);

    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.divider, width: 0.5),
        boxShadow: [
          BoxShadow(
            color: AppColors.cardShadow,
            blurRadius: 30,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.shopping_bag_outlined,
                  color: AppColors.primary, size: 22),
              const SizedBox(width: 10),
              Text(
                'Your Package',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '$itemCount service${itemCount == 1 ? '' : 's'} selected',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const Divider(height: 32),
          if (selectedServices.isEmpty)
            _buildEmptyState(context)
          else ...[
            ...selectedServices.map(
              (service) => _SelectedServiceRow(service: service),
            ),
            const Divider(height: 32),
            _buildTotalRow(context, totalPrice),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => context.go('/booking'),
                child: const Text('Proceed to Book'),
              ),
            ),
            const SizedBox(height: 8),
            Center(
              child: TextButton(
                onPressed: () =>
                    ref.read(packageBuilderProvider.notifier).clearAll(),
                child: const Text(
                  'Clear All',
                  style: TextStyle(color: AppColors.onSurfaceVariant),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Center(
        child: Column(
          children: [
            Icon(
              Icons.add_shopping_cart_outlined,
              size: 40,
              color: AppColors.onSurfaceVariant.withValues(alpha: 0.4),
            ),
            const SizedBox(height: 12),
            Text(
              'No services selected yet',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              'Toggle services from the list to build your package',
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTotalRow(BuildContext context, double total) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Total',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        Text(
          '\$${total.toStringAsFixed(0)}',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: AppColors.primary,
              ),
        ),
      ],
    );
  }
}

class _SelectedServiceRow extends ConsumerWidget {
  final ServiceModel service;

  const _SelectedServiceRow({required this.service});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service.name,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                Text(
                  service.category.label,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Text(
            '\$${service.effectivePrice.toStringAsFixed(0)}',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: AppColors.primary,
                ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => ref
                .read(packageBuilderProvider.notifier)
                .removeService(service.id),
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.error.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Icon(Icons.close, size: 14, color: AppColors.error),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
