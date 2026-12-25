import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../modules/website_one/presentation/pages/admin_dashboard_page.dart';
import '../../modules/website_one/presentation/pages/admin_home_page.dart';
import '../../modules/website_two/presentation/pages/customer_home_page.dart';
import '../../modules/website_two/presentation/pages/herbals_products_page.dart';
import '../../modules/website_two/presentation/pages/herbals_product_detail_page.dart';
import '../../modules/website_two/presentation/pages/herbals_categories_page.dart';
import '../../modules/website_two/presentation/pages/herbals_about_page.dart';
import '../../modules/website_two/presentation/pages/herbals_contact_page.dart';
import '../../modules/website_two/presentation/pages/herbals_blog_page.dart';

final appRouter = GoRouter(
  initialLocation: '/shree_jamuna_herbals',
  routes: [
    // Website One: Shree Jamuna Herbals
    GoRoute(path: '/shree_jamuna_herbals', builder: (_, s) => const CustomerHomePage()),
    GoRoute(path: '/shree_jamuna_herbals/products', builder: (_, s) => const HerbalsProductsPage()),
    GoRoute(
      path: '/shree_jamuna_herbals/products/:id',
      builder: (_, s) => HerbalsProductDetailPage(productId: s.pathParameters['id']!),
    ),
    GoRoute(path: '/shree_jamuna_herbals/categories', builder: (_, s) => const HerbalsCategoriesPage()),
    GoRoute(path: '/shree_jamuna_herbals/blog', builder: (_, s) => const HerbalsBlogPage()),
    GoRoute(path: '/shree_jamuna_herbals/about', builder: (_, s) => const HerbalsAboutPage()),
    GoRoute(path: '/shree_jamuna_herbals/contact', builder: (_, s) => const HerbalsContactPage()),

    // Website Two: Shree Jamuna Resin (shell with sidebar layout)
    ShellRoute(
      builder: (_, s, child) => AdminDashboardPage(child: child),
      routes: [
        GoRoute(path: '/shree_jamuna_resin', builder: (_, s) => const AdminHomePage()),
        GoRoute(path: '/shree_jamuna_resin/products', builder: (_, s) => const _PlaceholderPage(title: 'Products Management')),
        GoRoute(path: '/shree_jamuna_resin/categories', builder: (_, s) => const _PlaceholderPage(title: 'Categories Management')),
        GoRoute(path: '/shree_jamuna_resin/orders', builder: (_, s) => const _PlaceholderPage(title: 'Orders Management')),
        GoRoute(path: '/shree_jamuna_resin/customers', builder: (_, s) => const _PlaceholderPage(title: 'Customers')),
        GoRoute(path: '/shree_jamuna_resin/analytics', builder: (_, s) => const _PlaceholderPage(title: 'Analytics')),
        GoRoute(path: '/shree_jamuna_resin/settings', builder: (_, s) => const _PlaceholderPage(title: 'Settings')),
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
        child: Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600)),
      ),
    );
  }
}
