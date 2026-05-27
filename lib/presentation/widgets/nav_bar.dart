import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../providers/package_builder_provider.dart';
import 'responsive_layout.dart';

class NavBar extends ConsumerWidget {
  const NavBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itemCount = ref.watch(packageItemCountProvider);
    final isMobile = ResponsiveLayout.isMobile(context);

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.background,
        border: Border(
          bottom: BorderSide(color: AppColors.divider, width: 0.5),
        ),
      ),
      child: ResponsiveLayout(
        child: SizedBox(
          height: 72,
          child: Row(
            children: [
              _Logo(isMobile: isMobile),
              const Spacer(),
              if (!isMobile) ...[
                _NavLink(label: 'Services', onTap: () => context.go('/catalog')),
                const SizedBox(width: 32),
                _NavLink(
                  label: 'Package Builder',
                  onTap: () => context.go('/package-builder'),
                ),
                const SizedBox(width: 32),
              ],
              _PackageCartButton(itemCount: itemCount),
              if (isMobile) ...[
                const SizedBox(width: 8),
                _MobileMenuButton(itemCount: itemCount),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  final bool isMobile;

  const _Logo({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.go('/'),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Text(
                  'TW',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ),
            if (!isMobile) ...[
              const SizedBox(width: 12),
              Text(
                AppConstants.appName,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      letterSpacing: 1,
                    ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  final String label;
  final VoidCallback onTap;

  const _NavLink({required this.label, required this.onTap});

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 200),
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: _hovering
                    ? AppColors.primary
                    : AppColors.onSurface,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.3,
              ),
          child: Text(widget.label),
        ),
      ),
    );
  }
}

class _PackageCartButton extends StatelessWidget {
  final int itemCount;

  const _PackageCartButton({required this.itemCount});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.go('/package-builder'),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: itemCount > 0 ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: itemCount > 0 ? AppColors.primary : AppColors.divider,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.shopping_bag_outlined,
                size: 18,
                color: itemCount > 0 ? Colors.white : AppColors.onSurface,
              ),
              if (itemCount > 0) ...[
                const SizedBox(width: 6),
                Text(
                  '$itemCount',
                  style: TextStyle(
                    color: itemCount > 0 ? Colors.white : AppColors.onSurface,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _MobileMenuButton extends StatelessWidget {
  final int itemCount;

  const _MobileMenuButton({required this.itemCount});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.menu, color: AppColors.onSurface),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      offset: const Offset(0, 48),
      onSelected: (value) {
        switch (value) {
          case 'home':
            context.go('/');
          case 'catalog':
            context.go('/catalog');
          case 'builder':
            context.go('/package-builder');
          case 'admin':
            context.go('/admin');
        }
      },
      itemBuilder: (context) => [
        const PopupMenuItem(value: 'home', child: Text('Home')),
        const PopupMenuItem(value: 'catalog', child: Text('Services')),
        const PopupMenuItem(value: 'builder', child: Text('Package Builder')),
        const PopupMenuDivider(),
        const PopupMenuItem(value: 'admin', child: Text('Admin')),
      ],
    );
  }
}
