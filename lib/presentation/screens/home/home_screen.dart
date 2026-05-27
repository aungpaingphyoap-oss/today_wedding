import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/service_model.dart';
import '../../providers/service_provider.dart';
import '../../widgets/footer.dart';
import '../../widgets/nav_bar.dart';
import '../../widgets/responsive_layout.dart';
import '../../widgets/service_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const NavBar(),
            _HeroSection(),
            const SizedBox(height: 80),
            _CategoriesSection(),
            const SizedBox(height: 80),
            _PopularServicesSection(),
            const SizedBox(height: 80),
            _PackageBuilderCTA(),
            const SizedBox(height: 80),
            _StatsSection(),
            const SizedBox(height: 80),
            const Footer(),
          ],
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.surfaceVariant, AppColors.background],
        ),
      ),
      child: ResponsiveLayout(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: isMobile ? 48 : 80),
          child: Column(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Text(
                  AppConstants.tagline,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: AppColors.primaryDark,
                        letterSpacing: 1.5,
                      ),
                ),
              ),
              const SizedBox(height: 32),
              Text(
                'Your Dream Wedding,\nPerfectly Crafted',
                textAlign: TextAlign.center,
                style: isMobile
                    ? Theme.of(context).textTheme.displaySmall
                    : Theme.of(context).textTheme.displayLarge,
              ),
              const SizedBox(height: 24),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Text(
                  'Curate your perfect wedding experience with our premium '
                  'services. From bridal beauty to cinematic storytelling, '
                  'every detail is designed to make your day unforgettable.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.onSurfaceVariant,
                        height: 1.7,
                      ),
                ),
              ),
              const SizedBox(height: 40),
              Wrap(
                spacing: 16,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => context.go('/catalog'),
                    child: const Text('Explore Services'),
                  ),
                  OutlinedButton(
                    onPressed: () => context.go('/package-builder'),
                    child: const Text('Build Your Package'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoriesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);

    return ResponsiveLayout(
      child: Column(
        children: [
          Text(
            'Our Services',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Three pillars of wedding excellence',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 40),
          isMobile
              ? Column(
                  children: ServiceCategory.values
                      .map((c) => Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: _CategoryCard(category: c),
                          ))
                      .toList(),
                )
              : Row(
                  children: ServiceCategory.values
                      .map((c) => Expanded(
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                              child: _CategoryCard(category: c),
                            ),
                          ))
                      .toList(),
                ),
        ],
      ),
    );
  }
}

class _CategoryCard extends StatefulWidget {
  final ServiceCategory category;

  const _CategoryCard({required this.category});

  @override
  State<_CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<_CategoryCard> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final color = _getCategoryColor(widget.category);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: () => context.go('/catalog'),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: _hovering ? color.withValues(alpha: 0.06) : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: _hovering ? color.withValues(alpha: 0.3) : AppColors.divider,
              width: _hovering ? 1.5 : 0.5,
            ),
          ),
          child: Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: _hovering ? 0.15 : 0.08),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  _getCategoryIcon(widget.category),
                  color: color,
                  size: 28,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                widget.category.label,
                style: Theme.of(context).textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                widget.category.description,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      height: 1.5,
                    ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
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

class _PopularServicesSection extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final popular = ref.watch(popularServicesProvider);
    final crossAxisCount = ResponsiveLayout.getCrossAxisCount(context);

    return ResponsiveLayout(
      child: Column(
        children: [
          Text(
            'Most Popular',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Handpicked favorites by our couples',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 40),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              mainAxisSpacing: 24,
              crossAxisSpacing: 24,
              childAspectRatio: 0.72,
            ),
            itemCount: popular.length > 6 ? 6 : popular.length,
            itemBuilder: (context, index) =>
                ServiceCard(service: popular[index]),
          ),
          const SizedBox(height: 32),
          OutlinedButton(
            onPressed: () => context.go('/catalog'),
            child: const Text('View All Services'),
          ),
        ],
      ),
    );
  }
}

class _PackageBuilderCTA extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.surfaceVariant,
      padding: const EdgeInsets.symmetric(vertical: 64),
      child: ResponsiveLayout(
        child: Column(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.dashboard_customize_outlined,
                color: AppColors.primary,
                size: 28,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Custom Package Builder',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 12),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Text(
                'Mix and match services to create a personalized wedding '
                'package. See your total price update in real-time as you '
                'add or remove services.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.onSurfaceVariant,
                      height: 1.7,
                    ),
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () => context.go('/package-builder'),
              icon: const Icon(Icons.build_outlined, size: 18),
              label: const Text('Start Building'),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    final stats = [
      ('500+', 'Weddings'),
      ('98%', 'Satisfaction'),
      ('15+', 'Services'),
      ('5★', 'Rating'),
    ];

    return ResponsiveLayout(
      child: isMobile
          ? Wrap(
              spacing: 32,
              runSpacing: 24,
              alignment: WrapAlignment.center,
              children: stats
                  .map((s) => _StatItem(value: s.$1, label: s.$2))
                  .toList(),
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: stats
                  .map((s) => _StatItem(value: s.$1, label: s.$2))
                  .toList(),
            ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;

  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                color: AppColors.primary,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
