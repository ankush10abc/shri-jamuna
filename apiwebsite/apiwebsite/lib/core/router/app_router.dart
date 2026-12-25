import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../modules/website_one/presentation/pages/admin_dashboard_page.dart';
import '../../modules/website_one/presentation/pages/admin_home_page.dart';
import '../../modules/website_two/presentation/pages/customer_home_page.dart';

final appRouter = GoRouter(
  initialLocation: '/shree_jamuna_herbals',
  routes: [
    // Website One: Shree Jamuna Herbals
    GoRoute(path: '/shree_jamuna_herbals', builder: (_, _s) => const CustomerHomePage()),
    GoRoute(path: '/shree_jamuna_herbals/products', builder: (_, _s) => const _PlaceholderPage(title: 'Products')),
    GoRoute(path: '/shree_jamuna_herbals/categories', builder: (_, _s) => const _PlaceholderPage(title: 'Categories')),
    GoRoute(path: '/shree_jamuna_herbals/about', builder: (_, _s) => const _PlaceholderPage(title: 'About Us')),
    GoRoute(path: '/shree_jamuna_herbals/contact', builder: (_, _s) => const _PlaceholderPage(title: 'Contact')),

    // Website Two: Shree Jamuna Resin (shell with sidebar layout)
    ShellRoute(
      builder: (_, _s, child) => AdminDashboardPage(child: child),
      routes: [
        GoRoute(path: '/shree_jamuna_resin', builder: (_, _s) => const AdminHomePage()),
        GoRoute(path: '/shree_jamuna_resin/products', builder: (_, _s) => const _PlaceholderPage(title: 'Products Management')),
        GoRoute(path: '/shree_jamuna_resin/categories', builder: (_, _s) => const _PlaceholderPage(title: 'Categories Management')),
        GoRoute(path: '/shree_jamuna_resin/orders', builder: (_, _s) => const _PlaceholderPage(title: 'Orders Management')),
        GoRoute(path: '/shree_jamuna_resin/customers', builder: (_, _s) => const _PlaceholderPage(title: 'Customers')),
        GoRoute(path: '/shree_jamuna_resin/analytics', builder: (_, _s) => const _PlaceholderPage(title: 'Analytics')),
        GoRoute(path: '/shree_jamuna_resin/settings', builder: (_, _s) => const _PlaceholderPage(title: 'Settings')),
      ],
    ),
  ],
);

class _PlaceholderPage extends StatelessWidget {
  final String title;
  const _PlaceholderPage({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(title,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600)),
      ),
    );
  }
}
