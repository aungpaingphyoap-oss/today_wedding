import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/booking_model.dart';
import '../../../data/models/service_model.dart';
import '../../providers/admin_provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/service_provider.dart';
import '../../widgets/responsive_layout.dart';

class AdminDashboardScreen extends ConsumerStatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  ConsumerState<AdminDashboardScreen> createState() =>
      _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends ConsumerState<AdminDashboardScreen> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);

    return Scaffold(
      body: Column(
        children: [
          _AdminAppBar(
            onLogout: () {
              ref.read(authRepositoryProvider).logoutAdmin();
              ref.read(isAdminLoggedInProvider.notifier).state = false;
              context.go('/admin');
            },
          ),
          Expanded(
            child: isMobile
                ? _buildMobileLayout()
                : _buildDesktopLayout(),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      children: [
        _Sidebar(
          selectedIndex: _selectedTab,
          onTabChanged: (i) => setState(() => _selectedTab = i),
        ),
        Expanded(child: _buildContent()),
      ],
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        _MobileTabBar(
          selectedIndex: _selectedTab,
          onTabChanged: (i) => setState(() => _selectedTab = i),
        ),
        Expanded(child: _buildContent()),
      ],
    );
  }

  Widget _buildContent() {
    return switch (_selectedTab) {
      0 => _OverviewTab(),
      1 => _ServicesTab(),
      2 => _BookingsTab(),
      _ => _OverviewTab(),
    };
  }
}

class _AdminAppBar extends StatelessWidget {
  final VoidCallback onLogout;

  const _AdminAppBar({required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: AppColors.divider, width: 0.5),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Center(
              child: Text(
                'TW',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 11,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            'Admin Dashboard',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const Spacer(),
          TextButton.icon(
            onPressed: () => context.go('/'),
            icon: const Icon(Icons.open_in_new, size: 16),
            label: const Text('View Site'),
          ),
          const SizedBox(width: 8),
          TextButton.icon(
            onPressed: onLogout,
            icon:
                const Icon(Icons.logout, size: 16, color: AppColors.error),
            label: const Text('Logout',
                style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }
}

class _Sidebar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTabChanged;

  const _Sidebar({
    required this.selectedIndex,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      color: AppColors.surfaceVariant,
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        children: [
          _SidebarItem(
            icon: Icons.dashboard_outlined,
            label: 'Overview',
            isSelected: selectedIndex == 0,
            onTap: () => onTabChanged(0),
          ),
          _SidebarItem(
            icon: Icons.design_services_outlined,
            label: 'Services',
            isSelected: selectedIndex == 1,
            onTap: () => onTabChanged(1),
          ),
          _SidebarItem(
            icon: Icons.book_online_outlined,
            label: 'Bookings',
            isSelected: selectedIndex == 2,
            onTap: () => onTabChanged(2),
          ),
        ],
      ),
    );
  }
}

class _SidebarItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _SidebarItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_SidebarItem> createState() => _SidebarItemState();
}

class _SidebarItemState extends State<_SidebarItem> {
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
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: widget.isSelected
                ? AppColors.primary.withValues(alpha: 0.1)
                : _hovering
                    ? AppColors.primary.withValues(alpha: 0.05)
                    : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Icon(
                widget.icon,
                size: 20,
                color:
                    widget.isSelected ? AppColors.primary : AppColors.onSurfaceVariant,
              ),
              const SizedBox(width: 12),
              Text(
                widget.label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight:
                      widget.isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: widget.isSelected
                      ? AppColors.primary
                      : AppColors.onSurface,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MobileTabBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTabChanged;

  const _MobileTabBar({
    required this.selectedIndex,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surfaceVariant,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          _MobileTab(
            label: 'Overview',
            isSelected: selectedIndex == 0,
            onTap: () => onTabChanged(0),
          ),
          _MobileTab(
            label: 'Services',
            isSelected: selectedIndex == 1,
            onTap: () => onTabChanged(1),
          ),
          _MobileTab(
            label: 'Bookings',
            isSelected: selectedIndex == 2,
            onTap: () => onTabChanged(2),
          ),
        ],
      ),
    );
  }
}

class _MobileTab extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _MobileTab({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primary.withValues(alpha: 0.1)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              color: isSelected ? AppColors.primary : AppColors.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}

class _OverviewTab extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final services = ref.watch(allServicesProvider);
    final bookings = ref.watch(allBookingsProvider);
    final totalRevenue = bookings.fold<double>(0, (s, b) => s + b.totalPrice);
    final isMobile = ResponsiveLayout.isMobile(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Dashboard Overview',
              style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 24),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _StatCard(
                icon: Icons.design_services_outlined,
                label: 'Total Services',
                value: '${services.length}',
                color: AppColors.primary,
                width: isMobile ? double.infinity : 220,
              ),
              _StatCard(
                icon: Icons.book_online_outlined,
                label: 'Total Bookings',
                value: '${bookings.length}',
                color: AppColors.secondary,
                width: isMobile ? double.infinity : 220,
              ),
              _StatCard(
                icon: Icons.attach_money,
                label: 'Total Revenue',
                value: '\$${totalRevenue.toStringAsFixed(0)}',
                color: AppColors.accent,
                width: isMobile ? double.infinity : 220,
              ),
              _StatCard(
                icon: Icons.pending_outlined,
                label: 'Pending',
                value:
                    '${bookings.where((b) => b.status == BookingStatus.pending).length}',
                color: AppColors.gold,
                width: isMobile ? double.infinity : 220,
              ),
            ],
          ),
          if (bookings.isNotEmpty) ...[
            const SizedBox(height: 40),
            Text('Recent Bookings',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            ...bookings.reversed.take(5).map(
                  (b) => _BookingListItem(booking: b),
                ),
          ],
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  final double width;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.divider, width: 0.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(height: 16),
            Text(label,
                style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 4),
            Text(value,
                style: Theme.of(context).textTheme.headlineSmall),
          ],
        ),
      ),
    );
  }
}

class _ServicesTab extends ConsumerStatefulWidget {
  @override
  ConsumerState<_ServicesTab> createState() => _ServicesTabState();
}

class _ServicesTabState extends ConsumerState<_ServicesTab> {
  String? _editingServiceId;
  final _priceController = TextEditingController();

  @override
  void dispose() {
    _priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final services = ref.watch(allServicesProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('Manage Services',
                  style: Theme.of(context).textTheme.headlineSmall),
              const Spacer(),
              Text(
                '${services.length} services',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
          const SizedBox(height: 24),
          ...ServiceCategory.values.map((category) {
            final categoryServices =
                services.where((s) => s.category == category).toList();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(category.label,
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 12),
                ...categoryServices.map(
                  (service) => _ServiceManageItem(
                    service: service,
                    isEditing: _editingServiceId == service.id,
                    priceController: _priceController,
                    onEdit: () {
                      setState(() {
                        _editingServiceId = service.id;
                        _priceController.text =
                            service.price.toStringAsFixed(0);
                      });
                    },
                    onSave: () {
                      final newPrice =
                          double.tryParse(_priceController.text);
                      if (newPrice != null) {
                        ref
                            .read(serviceRepositoryProvider)
                            .updateService(
                                service.copyWith(price: newPrice));
                        ref.invalidate(allServicesProvider);
                      }
                      setState(() => _editingServiceId = null);
                    },
                    onCancel: () =>
                        setState(() => _editingServiceId = null),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            );
          }),
        ],
      ),
    );
  }
}

class _ServiceManageItem extends StatelessWidget {
  final ServiceModel service;
  final bool isEditing;
  final TextEditingController priceController;
  final VoidCallback onEdit;
  final VoidCallback onSave;
  final VoidCallback onCancel;

  const _ServiceManageItem({
    required this.service,
    required this.isEditing,
    required this.priceController,
    required this.onEdit,
    required this.onSave,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider, width: 0.5),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(service.name,
                    style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: 2),
                Text(
                  service.description,
                  style: Theme.of(context).textTheme.bodySmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          if (isEditing)
            SizedBox(
              width: 100,
              child: TextField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  prefixText: '\$',
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  isDense: true,
                ),
                autofocus: true,
              ),
            )
          else
            Text(
              '\$${service.price.toStringAsFixed(0)}',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: AppColors.primary,
                  ),
            ),
          const SizedBox(width: 12),
          if (isEditing) ...[
            IconButton(
              icon: const Icon(Icons.check, size: 18, color: AppColors.secondary),
              onPressed: onSave,
              tooltip: 'Save',
            ),
            IconButton(
              icon: const Icon(Icons.close, size: 18, color: AppColors.error),
              onPressed: onCancel,
              tooltip: 'Cancel',
            ),
          ] else
            IconButton(
              icon: const Icon(Icons.edit_outlined,
                  size: 18, color: AppColors.onSurfaceVariant),
              onPressed: onEdit,
              tooltip: 'Edit Price',
            ),
        ],
      ),
    );
  }
}

class _BookingsTab extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookings = ref.watch(allBookingsProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('All Bookings',
              style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 24),
          if (bookings.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 64),
                child: Column(
                  children: [
                    Icon(
                      Icons.book_online_outlined,
                      size: 48,
                      color: AppColors.onSurfaceVariant.withValues(alpha: 0.3),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No bookings yet',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppColors.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
            )
          else
            ...bookings.reversed.map(
              (booking) => _BookingListItem(booking: booking),
            ),
        ],
      ),
    );
  }
}

class _BookingListItem extends ConsumerWidget {
  final BookingModel booking;

  const _BookingListItem({required this.booking});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.divider, width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      booking.customerName,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      booking.customerPhone,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              _StatusChip(status: booking.status),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.calendar_today_outlined,
                  size: 14, color: AppColors.onSurfaceVariant),
              const SizedBox(width: 6),
              Text(
                '${booking.weddingDate.day}/${booking.weddingDate.month}/${booking.weddingDate.year}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(width: 20),
              const Icon(Icons.design_services_outlined,
                  size: 14, color: AppColors.onSurfaceVariant),
              const SizedBox(width: 6),
              Text(
                '${booking.serviceIds.length} services',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const Spacer(),
              Text(
                '\$${booking.totalPrice.toStringAsFixed(0)}',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.primary,
                    ),
              ),
            ],
          ),
          if (booking.notes != null) ...[
            const SizedBox(height: 8),
            Text(
              'Note: ${booking.notes}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontStyle: FontStyle.italic,
                  ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          const SizedBox(height: 12),
          Row(
            children: [
              if (booking.status == BookingStatus.pending) ...[
                _ActionButton(
                  label: 'Confirm',
                  color: AppColors.secondary,
                  onTap: () => ref
                      .read(allBookingsProvider.notifier)
                      .updateStatus(booking.id, BookingStatus.confirmed),
                ),
                const SizedBox(width: 8),
                _ActionButton(
                  label: 'Cancel',
                  color: AppColors.error,
                  onTap: () => ref
                      .read(allBookingsProvider.notifier)
                      .updateStatus(booking.id, BookingStatus.cancelled),
                ),
              ],
              if (booking.status == BookingStatus.confirmed)
                _ActionButton(
                  label: 'Complete',
                  color: AppColors.primary,
                  onTap: () => ref
                      .read(allBookingsProvider.notifier)
                      .updateStatus(booking.id, BookingStatus.completed),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final BookingStatus status;

  const _StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    final (color, bgColor) = switch (status) {
      BookingStatus.pending => (AppColors.gold, AppColors.gold.withValues(alpha: 0.1)),
      BookingStatus.confirmed => (AppColors.secondary, AppColors.secondary.withValues(alpha: 0.1)),
      BookingStatus.completed => (AppColors.primary, AppColors.primary.withValues(alpha: 0.1)),
      BookingStatus.cancelled => (AppColors.error, AppColors.error.withValues(alpha: 0.1)),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ),
      ),
    );
  }
}
