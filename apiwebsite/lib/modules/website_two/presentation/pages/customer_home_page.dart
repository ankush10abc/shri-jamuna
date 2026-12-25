import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../shared/widgets/app_header.dart';
import '../../../../shared/widgets/app_footer.dart';
import '../../../../shared/widgets/hero_banner_slider.dart';
import '../../../../shared/widgets/category_grid.dart';
import '../../../../shared/widgets/product_card.dart';
import '../../../../shared/widgets/trust_badges_bar.dart';
import '../../../../shared/layout/responsive_layout.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/config/app_constants.dart';

class CustomerHomePage extends StatelessWidget {
  const CustomerHomePage({super.key});

  static final List<BannerSlide> _slides = [
    BannerSlide(
      imageUrl: 'https://images.unsplash.com/photo-1556228578-8c89e6adf883?w=1400',
      headline: 'Pure Ayurvedic\nWellness',
      subheadline: 'Handcrafted with nature\'s finest herbs',
      ctaLabel: 'Shop Now',
    ),
    BannerSlide(
      imageUrl: 'https://images.unsplash.com/photo-1608571423902-eed4a5ad8108?w=1400',
      headline: 'Natural Skincare\nCollection',
      subheadline: 'Nourish your skin the natural way',
      ctaLabel: 'Explore',
    ),
    BannerSlide(
      imageUrl: 'https://images.unsplash.com/photo-1515377905703-c4788e51af15?w=1400',
      headline: 'Herbal Health\nSupplements',
      subheadline: 'Ancient wisdom, modern wellness',
      ctaLabel: 'Discover',
    ),
  ];

  static final List<CategoryItem> _categories = [
    CategoryItem(
      name: 'Skincare',
      imageUrl: 'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=400',
    ),
    CategoryItem(
      name: 'Hair Care',
      imageUrl: 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?w=400',
    ),
    CategoryItem(
      name: 'Health Supplements',
      imageUrl: 'https://images.unsplash.com/photo-1512069772995-ec65ed45afd6?w=400',
    ),
    CategoryItem(
      name: 'Essential Oils',
      imageUrl: 'https://images.unsplash.com/photo-1608571423902-eed4a5ad8108?w=400',
    ),
    CategoryItem(
      name: 'Herbal Teas',
      imageUrl: 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=400',
    ),
    CategoryItem(
      name: 'Body Care',
      imageUrl: 'https://images.unsplash.com/photo-1515377905703-c4788e51af15?w=400',
    ),
    CategoryItem(
      name: 'Face Care',
      imageUrl: 'https://images.unsplash.com/photo-1556228578-8c89e6adf883?w=400',
    ),
    CategoryItem(
      name: 'Wellness',
      imageUrl: 'https://images.unsplash.com/photo-1506126613408-eca07ce68773?w=400',
    ),
  ];

  static final _featuredProducts = [
    (
      'Kumkumadi Face Oil',
      'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=400',
      899.0,
      1199.0,
      'Bestseller',
    ),
    (
      'Brahmi Hair Oil',
      'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?w=400',
      549.0,
      699.0,
      null,
    ),
    (
      'Ashwagandha Capsules',
      'https://images.unsplash.com/photo-1512069772995-ec65ed45afd6?w=400',
      449.0,
      null,
      'New',
    ),
    (
      'Rose Water Toner',
      'https://images.unsplash.com/photo-1608571423902-eed4a5ad8108?w=400',
      299.0,
      399.0,
      null,
    ),
    (
      'Tulsi Green Tea',
      'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=400',
      349.0,
      null,
      null,
    ),
    (
      'Neem Face Wash',
      'https://images.unsplash.com/photo-1556228578-8c89e6adf883?w=400',
      249.0,
      349.0,
      'Sale',
    ),
    (
      'Triphala Churna',
      'https://images.unsplash.com/photo-1515377905703-c4788e51af15?w=400',
      199.0,
      null,
      null,
    ),
    (
      'Lavender Body Lotion',
      'https://images.unsplash.com/photo-1506126613408-eca07ce68773?w=400',
      399.0,
      499.0,
      null,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Sticky header
          SliverAppBar(
            pinned: true,
            floating: true,
            snap: true,
            expandedHeight: 0,
            toolbarHeight: 0,
            flexibleSpace: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const AnnouncementBar(
                    message: '🌿 Free shipping on orders above ₹500 | Use code NATURAL10 for 10% off'),
                AppHeader(
                  logoText: 'shriJamunaHerbals',
                  navItems: AppConstants.herbalsNavItems,
                  onNavTap: (route) => context.go(route),
                ),
                const Divider(height: 1, color: AppColors.customerDivider),
              ],
            ),
            collapsedHeight: 110,
          ),
          SliverToBoxAdapter(
            child: Column(
              children: [
                // Hero Banner
                HeroBannerSlider(slides: _slides),

                // Trust badges
                const TrustBadgesBar(),

                // Categories
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: ResponsiveLayout.isMobile(context) ? 16 : 60,
                    vertical: 48,
                  ),
                  child: CategoryGrid(
                    categories: _categories,
                    sectionTitle: 'Shop by Category',
                  ),
                ),

                // Featured Products
                Container(
                  color: const Color(0xFFF9FBF9),
                  padding: EdgeInsets.symmetric(
                    horizontal: ResponsiveLayout.isMobile(context) ? 16 : 60,
                    vertical: 48,
                  ),
                  child: Column(
                    children: [
                      SectionHeader(
                        title: 'Featured Products',
                        viewAllLabel: 'View All →',
                        onViewAll: () => context.go('/shree_jamuna_herbals/products'),
                      ),
                      const SizedBox(height: 24),
                      _ProductGrid(products: _featuredProducts),
                    ],
                  ),
                ),

                // Newsletter section
                const _NewsletterSection(),

                // Footer
                AppFooter(
                  brandName: 'shriJamunaHerbals',
                  tagline:
                      'Bringing you the finest Ayurvedic and natural products\nfor holistic wellness since 2010.',
                  sections: [
                    FooterSection(title: 'Quick Links', links: [
                      FooterLink(label: 'About Us'),
                      FooterLink(label: 'Products'),
                      FooterLink(label: 'Blog'),
                      FooterLink(label: 'Contact'),
                    ]),
                    FooterSection(title: 'Customer Care', links: [
                      FooterLink(label: 'Track Order'),
                      FooterLink(label: 'Returns & Refunds'),
                      FooterLink(label: 'Shipping Policy'),
                      FooterLink(label: 'FAQ'),
                    ]),
                    FooterSection(title: 'Contact', links: [
                      FooterLink(label: 'info@shriJamunaHerbals.com'),
                      FooterLink(label: '+91 98765 43210'),
                      FooterLink(label: 'Mon–Sat: 9am–6pm'),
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

class _ProductGrid extends StatelessWidget {
  final List<(String, String, double, double?, String?)> products;
  const _ProductGrid({required this.products});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final crossAxisCount = width < 480 ? 2 : width < 768 ? 3 : 4;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.72,
      ),
      itemCount: products.length,
      itemBuilder: (_, i) {
        final p = products[i];
        return ProductCard(
          name: p.$1,
          imageUrl: p.$2,
          price: p.$3,
          originalPrice: p.$4,
          badge: p.$5,
        );
      },
    );
  }
}

class _NewsletterSection extends StatelessWidget {
  const _NewsletterSection();

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 24 : 80, vertical: 56),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1B5E20), Color(0xFF388E3C)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        children: [
          Text(
            'Stay Connected with Nature',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: isMobile ? 22 : 32,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Subscribe for exclusive offers, wellness tips & new arrivals',
            textAlign: TextAlign.center,
            style: TextStyle(
                color: Colors.white.withOpacity(0.8), fontSize: 15),
          ),
          const SizedBox(height: 28),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Enter your email',
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.horizontal(
                            left: Radius.circular(4)),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.customerAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 14),
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.horizontal(
                          right: Radius.circular(4)),
                    ),
                    elevation: 0,
                  ),
                  child: const Text('Subscribe',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
