import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../presentation/providers/auth_provider.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/catalog/catalog_screen.dart';
import '../../presentation/screens/catalog/service_detail_screen.dart';
import '../../presentation/screens/package_builder/package_builder_screen.dart';
import '../../presentation/screens/booking/booking_screen.dart';
import '../../presentation/screens/admin/admin_login_screen.dart';
import '../../presentation/screens/admin/admin_dashboard_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final isAdmin = ref.read(isAdminLoggedInProvider);
      final isAdminRoute =
          state.matchedLocation.startsWith('/admin/dashboard');
      if (isAdminRoute && !isAdmin) {
        return '/admin';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        pageBuilder: (context, state) => const MaterialPage(
          child: HomeScreen(),
        ),
      ),
      GoRoute(
        path: '/catalog',
        name: 'catalog',
        pageBuilder: (context, state) => const MaterialPage(
          child: CatalogScreen(),
        ),
      ),
      GoRoute(
        path: '/service/:id',
        name: 'serviceDetail',
        pageBuilder: (context, state) => MaterialPage(
          child: ServiceDetailScreen(
            serviceId: state.pathParameters['id']!,
          ),
        ),
      ),
      GoRoute(
        path: '/package-builder',
        name: 'packageBuilder',
        pageBuilder: (context, state) => const MaterialPage(
          child: PackageBuilderScreen(),
        ),
      ),
      GoRoute(
        path: '/booking',
        name: 'booking',
        pageBuilder: (context, state) => const MaterialPage(
          child: BookingScreen(),
        ),
      ),
      GoRoute(
        path: '/admin',
        name: 'adminLogin',
        pageBuilder: (context, state) => const MaterialPage(
          child: AdminLoginScreen(),
        ),
      ),
      GoRoute(
        path: '/admin/dashboard',
        name: 'adminDashboard',
        pageBuilder: (context, state) => const MaterialPage(
          child: AdminDashboardScreen(),
        ),
      ),
    ],
  );
});
