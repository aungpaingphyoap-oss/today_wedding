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

class ServiceDetailScreen extends ConsumerWidget {
  final String serviceId;

  const ServiceDetailScreen({super.key, required this.serviceId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final service = ref.watch(serviceByIdProvider(serviceId));

    if (service == null) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: AppColors.onSurfaceVariant),
              const SizedBox(height: 16),
              const Text('Service not found'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => context.go('/catalog'),
                child: const Text('Back to Catalog'),
              ),
            ],
          ),
        ),
      );
    }

    final isSelected = ref
        .watch(packageBuilderProvider)
        .selectedServiceIds
        .contains(service.id);
    final isMobile = ResponsiveLayout.isMobile(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const NavBar(),
            const SizedBox(height: 24),
            ResponsiveLayout(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Breadcrumb(service: service),
                  const SizedBox(height: 32),
                  if (isMobile)
                    _buildMobileLayout(context, ref, service, isSelected)
                  else
                    _buildDesktopLayout(context, ref, service, isSelected),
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

  Widget _buildDesktopLayout(
    BuildContext context,
    WidgetRef ref,
    ServiceModel service,
    bool isSelected,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 3,
          child: _ImageSection(service: service),
        ),
        const SizedBox(width: 48),
        Expanded(
          flex: 2,
          child: _DetailSection(
            service: service,
            isSelected: isSelected,
            ref: ref,
          ),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(
    BuildContext context,
    WidgetRef ref,
    ServiceModel service,
    bool isSelected,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _ImageSection(service: service),
        const SizedBox(height: 32),
        _DetailSection(
          service: service,
          isSelected: isSelected,
          ref: ref,
        ),
      ],
    );
  }
}

class _Breadcrumb extends StatelessWidget {
  final ServiceModel service;

  const _Breadcrumb({required this.service});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => context.go('/catalog'),
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: Text(
              'Services',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.primary,
                  ),
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Icon(Icons.chevron_right, size: 16, color: AppColors.onSurfaceVariant),
        ),
        Text(
          service.category.label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.primary,
              ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Icon(Icons.chevron_right, size: 16, color: AppColors.onSurfaceVariant),
        ),
        Flexible(
          child: Text(
            service.name,
            style: Theme.of(context).textTheme.bodySmall,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _ImageSection extends StatelessWidget {
  final ServiceModel service;

  const _ImageSection({required this.service});

  @override
  Widget build(BuildContext context) {
    final color = _getCategoryColor(service.category);
    return Container(
      height: 420,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Center(
            child: Icon(
              _getCategoryIcon(service.category),
              size: 80,
              color: color.withValues(alpha: 0.2),
            ),
          ),
          if (service.isPopular)
            Positioned(
              top: 16,
              left: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.gold,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.star, size: 16, color: Colors.white),
                    SizedBox(width: 6),
                    Text(
                      'Popular Choice',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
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

class _DetailSection extends StatelessWidget {
  final ServiceModel service;
  final bool isSelected;
  final WidgetRef ref;

  const _DetailSection({
    required this.service,
    required this.isSelected,
    required this.ref,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.primaryLight.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            service.category.label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.primaryDark,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
        const SizedBox(height: 16),
        Text(service.name, style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (service.discountPrice != null) ...[
              Text(
                '\$${service.price.toStringAsFixed(0)}',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      decoration: TextDecoration.lineThrough,
                      color: AppColors.onSurfaceVariant,
                    ),
              ),
              const SizedBox(width: 12),
            ],
            Text(
              '\$${service.effectivePrice.toStringAsFixed(0)}',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    color: AppColors.primary,
                  ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text(
          service.description,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.onSurfaceVariant,
                height: 1.7,
              ),
        ),
        if (service.features.isNotEmpty) ...[
          const SizedBox(height: 32),
          Text("What's Included",
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 16),
          ...service.features.map(
            (feature) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Icon(
                      Icons.check,
                      size: 14,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      feature,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
        const SizedBox(height: 32),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () {
              ref
                  .read(packageBuilderProvider.notifier)
                  .toggleService(service.id);
            },
            icon: Icon(isSelected ? Icons.check : Icons.add, size: 18),
            label: Text(
              isSelected ? 'Added to Package' : 'Add to Package',
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor:
                  isSelected ? AppColors.secondary : AppColors.primary,
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () => context.go('/catalog'),
            child: const Text('Back to Services'),
          ),
        ),
      ],
    );
  }
}
