import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../modules/website_one/presentation/pages/admin_dashboard_page.dart';
import '../../modules/website_one/presentation/pages/admin_home_page.dart';
import '../../modules/website_one/presentation/pages/resin_home_page.dart';
import '../../modules/website_one/data/resin_data.dart';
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

    // Website Two: Shree Jamuna Resin
    GoRoute(path: '/shree_jamuna_resin', builder: (_, s) => const ResinHomePage()),
    GoRoute(path: '/shree_jamuna_resin/products', builder: (_, s) => const _ResinCatalogPage()),
    GoRoute(path: '/shree_jamuna_resin/categories', builder: (_, s) => const _ResinCatalogPage()),
    GoRoute(path: '/shree_jamuna_resin/about', builder: (_, s) => const _ResinInfoPage(title: 'About Shree Jamuna Resin')),
    GoRoute(path: '/shree_jamuna_resin/contact', builder: (_, s) => const _ResinInfoPage(title: 'Request a Resin Enquiry')),

    // Resin administration remains available separately from the public site.
    ShellRoute(
      builder: (_, s, child) => AdminDashboardPage(child: child),
      routes: [
        GoRoute(path: '/shree_jamuna_resin/admin', builder: (_, s) => const AdminHomePage()),
        GoRoute(path: '/shree_jamuna_resin/admin/products', builder: (_, s) => const _PlaceholderPage(title: 'Products Management')),
        GoRoute(path: '/shree_jamuna_resin/admin/categories', builder: (_, s) => const _PlaceholderPage(title: 'Categories Management')),
        GoRoute(path: '/shree_jamuna_resin/admin/orders', builder: (_, s) => const _PlaceholderPage(title: 'Orders Management')),
        GoRoute(path: '/shree_jamuna_resin/admin/customers', builder: (_, s) => const _PlaceholderPage(title: 'Customers')),
        GoRoute(path: '/shree_jamuna_resin/admin/analytics', builder: (_, s) => const _PlaceholderPage(title: 'Analytics')),
        GoRoute(path: '/shree_jamuna_resin/admin/settings', builder: (_, s) => const _PlaceholderPage(title: 'Settings')),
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

class _ResinCatalogPage extends StatelessWidget {
  const _ResinCatalogPage();

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Resin Product Range')),
        body: ListView(
          padding: const EdgeInsets.all(24),
          children: const [
            Text('Industrial resin systems', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Browse resin families and contact our team for grade availability, technical data and quotations.'),
            SizedBox(height: 24),
            _ResinCategoryList(),
          ],
        ),
      );
}

class _ResinCategoryList extends StatelessWidget {
  const _ResinCategoryList();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final category in ResinData.categories)
          Card(child: ListTile(leading: const Icon(Icons.science_outlined), title: Text(category.name), subtitle: Text('${category.productCount} listed grades · Request product specifications and availability'))),
      ],
    );
  }
}

class _ResinInfoPage extends StatefulWidget {
  final String title;
  const _ResinInfoPage({required this.title});

  @override
  State<_ResinInfoPage> createState() => _ResinInfoPageState();
}

class _ResinInfoPageState extends State<_ResinInfoPage> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(widget.title)),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: widget.title.startsWith('About')
                  ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(widget.title, style: Theme.of(context).textTheme.headlineMedium),
                      const SizedBox(height: 16),
                      const Text('Shree Jamuna Resin supplies industrial resin systems for coatings, construction, composites, electrical and other manufacturing applications.'),
                      const SizedBox(height: 12),
                      const Text('Our product range includes epoxy, polyester, alkyd, phenolic, acrylic and polyurethane resins. Contact our team for grade selection and technical information.'),
                    ])
                  : Form(
                      key: _formKey,
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(widget.title, style: Theme.of(context).textTheme.headlineMedium),
                        const SizedBox(height: 16),
                        const Text('Share your application and resin requirements. Our team can follow up with product and technical information.'),
                        const SizedBox(height: 20),
                        TextFormField(decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder()), validator: _required),
                        const SizedBox(height: 14),
                        TextFormField(decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()), keyboardType: TextInputType.emailAddress, validator: _required),
                        const SizedBox(height: 14),
                        TextFormField(decoration: const InputDecoration(labelText: 'Application or product requirement', border: OutlineInputBorder()), minLines: 3, maxLines: 5, validator: _required),
                        const SizedBox(height: 16),
                        FilledButton(onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Thank you. Your enquiry details are ready for follow-up.')));
                          }
                        }, child: const Text('Submit enquiry')),
                      ]),
                    ),
            ),
          ),
        ),
      );

  static String? _required(String? value) => value == null || value.trim().isEmpty ? 'Please enter this information' : null;
}
