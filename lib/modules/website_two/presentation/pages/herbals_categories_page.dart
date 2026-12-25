import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../shared/widgets/app_header.dart';
import '../../../../shared/widgets/app_footer.dart';
import '../../../../shared/layout/responsive_layout.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/config/app_constants.dart';
import '../../data/herbals_data.dart';

class HerbalsCategoriesPage extends StatelessWidget {
  const HerbalsCategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    return Scaffold(
      backgroundColor: AppColors.herbBg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true, floating: true, snap: true,
            toolbarHeight: 0, collapsedHeight: 110, expandedHeight: 0,
            flexibleSpace: Column(mainAxisSize: MainAxisSize.min, children: [
              AnnouncementBar(message: '🌿 Free shipping on orders above ₹500', bgColor: AppColors.herbAnnouncement),
              AppHeader(
                logoText: 'Shri Jamuna',
                navItems: AppConstants.herbalsNavItems,
                primaryColor: AppColors.herbPrimary,
                onNavTap: (r) => context.go(r),
              ),
              const Divider(height: 1, color: AppColors.herbDivider),
            ]),
          ),
          SliverToBoxAdapter(
            child: Column(
              children: [
                // Page hero
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 60, vertical: 48),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF1B5E20), Color(0xFF2E7D32)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    // Breadcrumb
                    Row(children: [
                      GestureDetector(
                        onTap: () => context.go('/shree_jamuna_herbals'),
                        child: const Text('Home', style: TextStyle(color: Colors.white70, fontSize: 13)),
                      ),
                      const Text(' / ', style: TextStyle(color: Colors.white38, fontSize: 13)),
                      const Text('Categories', style: TextStyle(color: Colors.white, fontSize: 13)),
                    ]),
                    const SizedBox(height: 16),
                    const Text('All Categories',
                        style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    const Text('Explore our complete range of Ayurvedic & herbal product categories',
                        style: TextStyle(color: Colors.white70, fontSize: 15)),
                  ]),
                ),

                // Categories grid
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 60, vertical: 48),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Browse by Category',
                          style: Theme.of(context).textTheme.headlineMedium),
                      const SizedBox(height: 6),
                      Container(width: 48, height: 3, color: AppColors.herbPrimary),
                      const SizedBox(height: 32),
                      _CategoriesGrid(onCategoryTap: (id) =>
                          context.go('/shree_jamuna_herbals/products?category=$id')),
                    ],
                  ),
                ),

                // Why choose us strip
                Container(
                  color: AppColors.herbCategoryBg,
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 60, vertical: 48),
                  child: Column(children: [
                    Text('Why Choose Shri Jamuna?',
                        style: Theme.of(context).textTheme.headlineMedium,
                        textAlign: TextAlign.center),
                    const SizedBox(height: 6),
                    Center(child: Container(width: 48, height: 3, color: AppColors.herbPrimary)),
                    const SizedBox(height: 32),
                    _WhyChooseGrid(isMobile: isMobile),
                  ]),
                ),

                AppFooter(
                  brandName: 'Shri Jamuna',
                  tagline: 'Pure Ayurvedic products for holistic wellness.',
                  bgColor: AppColors.herbFooterBg,
                  sections: [
                    FooterSection(title: 'Quick Links', links: [
                      FooterLink(label: 'Home', onTap: () => context.go('/shree_jamuna_herbals')),
                      FooterLink(label: 'Products', onTap: () => context.go('/shree_jamuna_herbals/products')),
                      FooterLink(label: 'About Us', onTap: () => context.go('/shree_jamuna_herbals/about')),
                      FooterLink(label: 'Contact', onTap: () => context.go('/shree_jamuna_herbals/contact')),
                    ]),
                    FooterSection(title: 'Contact', links: [
                      FooterLink(label: 'info@shrijamuna.com'),
                      FooterLink(label: '+91 70003 04456'),
                    ]),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoriesGrid extends StatelessWidget {
  final void Function(String) onCategoryTap;
  const _CategoriesGrid({required this.onCategoryTap});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final cols = w < 480 ? 2 : w < 768 ? 3 : 4;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: cols,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: 0.82,
      ),
      itemCount: HerbalsData.categories.length,
      itemBuilder: (_, i) {
        final cat = HerbalsData.categories[i];
        return _CategoryCard(
          name: cat.name,
          imageUrl: cat.imageUrl,
          productCount: cat.productCount,
          onTap: () => onCategoryTap(cat.id),
        );
      },
    );
  }
}

class _CategoryCard extends StatefulWidget {
  final String name;
  final String imageUrl;
  final int productCount;
  final VoidCallback onTap;
  const _CategoryCard({required this.name, required this.imageUrl, required this.productCount, required this.onTap});

  @override
  State<_CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<_CategoryCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: _hovered ? 0.14 : 0.07),
                blurRadius: _hovered ? 20 : 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        widget.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          color: AppColors.herbCategoryBg,
                          child: const Icon(Icons.eco_outlined, size: 48, color: AppColors.herbPrimary),
                        ),
                      ),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              Colors.black.withValues(alpha: _hovered ? 0.5 : 0.3),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                      if (_hovered)
                        Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: AppColors.herbPrimary,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text('Shop Now',
                                style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.name,
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.herbText)),
                    const SizedBox(height: 4),
                    Text('${widget.productCount} Products',
                        style: const TextStyle(fontSize: 12, color: AppColors.herbTextLight)),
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

class _WhyChooseGrid extends StatelessWidget {
  final bool isMobile;
  const _WhyChooseGrid({required this.isMobile});

  static const _items = [
    (Icons.eco_outlined, '100% Natural', 'All products made from pure, natural and organic ingredients'),
    (Icons.science_outlined, 'Lab Tested', 'Every batch tested for purity, potency and safety'),
    (Icons.verified_outlined, 'GMP Certified', 'Manufactured in GMP certified facilities'),
    (Icons.local_shipping_outlined, 'Fast Delivery', 'Pan India delivery within 3–5 business days'),
    (Icons.replay_outlined, 'Easy Returns', '7-day hassle-free return policy'),
    (Icons.support_agent_outlined, '24/7 Support', 'Expert wellness advisors always available'),
  ];

  @override
  Widget build(BuildContext context) {
    final cols = isMobile ? 2 : 3;
    return GridView.count(
      crossAxisCount: cols,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 20,
      mainAxisSpacing: 20,
      childAspectRatio: isMobile ? 1.3 : 1.8,
      children: _items.map((item) => Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(item.$1, color: AppColors.herbPrimary, size: 28),
            const SizedBox(height: 10),
            Text(item.$2, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.herbText)),
            const SizedBox(height: 4),
            Text(item.$3, style: const TextStyle(fontSize: 12, color: AppColors.herbTextLight, height: 1.4)),
          ],
        ),
      )).toList(),
    );
  }
}
