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
import '../../data/herbals_data.dart';

import '../../../../shared/models/product_model.dart';

class HerbalsHomePage extends StatelessWidget {
  const HerbalsHomePage({super.key});

  static final List<BannerSlide> _slides = [
    BannerSlide(
      imageUrl: 'https://images.unsplash.com/photo-1556228578-8c89e6adf883?w=1400',
      headline: 'Pure Ayurvedic\nWellness',
      subheadline: 'Handcrafted with nature\'s finest herbs',
      ctaLabel: 'Shop Now',
      ctaColor: AppColors.herbPrimary,
    ),
    BannerSlide(
      imageUrl: 'https://images.unsplash.com/photo-1608571423902-eed4a5ad8108?w=1400',
      headline: 'Natural Skincare\nCollection',
      subheadline: 'Nourish your skin the natural way',
      ctaLabel: 'Explore',
      ctaColor: AppColors.herbPrimary,
    ),
    BannerSlide(
      imageUrl: 'https://images.unsplash.com/photo-1515377905703-c4788e51af15?w=1400',
      headline: 'Herbal Health\nSupplements',
      subheadline: 'Ancient wisdom, modern wellness',
      ctaLabel: 'Discover',
      ctaColor: AppColors.herbPrimary,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    final hPad = isMobile ? 16.0 : 60.0;

    return Scaffold(
      backgroundColor: AppColors.herbBg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            floating: true,
            snap: true,
            toolbarHeight: 0,
            collapsedHeight: 110,
            expandedHeight: 0,
            flexibleSpace: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnnouncementBar(
                  message: '🌿 Free shipping on orders above ₹500 | Use code HERB10 for 10% off',
                  bgColor: AppColors.herbAnnouncement,
                ),
                AppHeader(
                  logoText: 'Shree Jamuna Herbals',
                  navItems: AppConstants.herbalsNavItems,
                  primaryColor: AppColors.herbPrimary,
                  onNavTap: (r) => context.go(r),
                ),
                const Divider(height: 1, color: AppColors.herbDivider),
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: Column(
              children: [
                HeroBannerSlider(slides: _slides),
                const TrustBadgesBar(),
                // Categories
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 48),
                  child: CategoryGrid(
                    categories: HerbalsData.categories
                        .map((c) => CategoryItem(
                              name: c.name,
                              imageUrl: c.imageUrl,
                              onTap: () => context.go('/shree_jamuna_herbals/categories'),
                            ))
                        .toList(),
                    sectionTitle: 'Shop by Category',
                    accentColor: AppColors.herbPrimary,
                  ),
                ),
                // Featured Products
                Container(
                  color: const Color(0xFFF1F8F1),
                  padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 48),
                  child: Column(
                    children: [
                      SectionHeader(
                        title: 'Featured Products',
                        viewAllLabel: 'View All →',
                        onViewAll: () => context.go('/shree_jamuna_herbals/products'),
                        accentColor: AppColors.herbPrimary,
                      ),
                      const SizedBox(height: 24),
                      _ProductGrid(
                        products: HerbalsData.products.take(8).toList(),
                        primaryColor: AppColors.herbPrimary,
                        onTap: (id) => context.go('/shree_jamuna_herbals/products/$id'),
                      ),
                    ],
                  ),
                ),
                // Why Choose Us
                _WhyChooseUsSection(
                  primary: AppColors.herbPrimary,
                  items: const [
                    (Icons.eco_outlined, '100% Natural', 'No chemicals, no preservatives. Pure herbal goodness.'),
                    (Icons.verified_outlined, 'GMP Certified', 'Manufactured in certified facilities with strict quality control.'),
                    (Icons.science_outlined, 'Ayurveda Backed', 'Formulations based on ancient Ayurvedic texts and modern research.'),
                    (Icons.favorite_outline, 'Cruelty Free', 'Never tested on animals. Ethical and sustainable practices.'),
                  ],
                ),
                // Testimonials
                _TestimonialsSection(primary: AppColors.herbPrimary),
                // Newsletter
                _NewsletterSection(
                  primary: AppColors.herbPrimary,
                  gradientColors: const [Color(0xFF1B5E20), Color(0xFF388E3C)],
                ),
                AppFooter(
                  brandName: 'Shree Jamuna Herbals',
                  tagline: 'Bringing you the finest Ayurvedic and natural\nproducts for holistic wellness since 2010.',
                  bgColor: AppColors.herbFooterBg,
                  sections: [
                    FooterSection(title: 'Quick Links', links: [
                      FooterLink(label: 'About Us', onTap: () => context.go('/shree_jamuna_herbals/about')),
                      FooterLink(label: 'Products', onTap: () => context.go('/shree_jamuna_herbals/products')),
                      FooterLink(label: 'Categories', onTap: () => context.go('/shree_jamuna_herbals/categories')),
                      FooterLink(label: 'Contact', onTap: () => context.go('/shree_jamuna_herbals/contact')),
                    ]),
                    FooterSection(title: 'Customer Care', links: [
                      FooterLink(label: 'Track Order'),
                      FooterLink(label: 'Returns & Refunds'),
                      FooterLink(label: 'Shipping Policy'),
                      FooterLink(label: 'FAQ'),
                    ]),
                    FooterSection(title: 'Contact Us', links: [
                      FooterLink(label: 'info@shreejamunherbals.com'),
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
  final List<ProductModel> products;
  final Color primaryColor;
  final void Function(String id) onTap;

  const _ProductGrid({required this.products, required this.primaryColor, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final cols = w < 480 ? 2 : w < 768 ? 3 : 4;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: cols, crossAxisSpacing: 16, mainAxisSpacing: 16, childAspectRatio: 0.72,
      ),
      itemCount: products.length,
      itemBuilder: (_, i) {
        final p = products[i];
        return ProductCard(
          name: p.name, imageUrl: p.imageUrl, price: p.price,
          originalPrice: p.originalPrice, badge: p.badge,
          primaryColor: primaryColor, badgeColor: primaryColor,
          onTap: () => onTap(p.id),
        );
      },
    );
  }
}

class _WhyChooseUsSection extends StatelessWidget {
  final Color primary;
  final List<(IconData, String, String)> items;
  const _WhyChooseUsSection({required this.primary, required this.items});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 60, vertical: 56),
      child: Column(
        children: [
          SectionHeader(title: 'Why Choose Us', accentColor: primary),
          const SizedBox(height: 32),
          isMobile
              ? Column(children: items.map((i) => Padding(padding: const EdgeInsets.only(bottom: 24), child: _WhyCard(item: i, primary: primary))).toList())
              : Row(
                  children: items.map((i) => Expanded(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: _WhyCard(item: i, primary: primary)))).toList(),
                ),
        ],
      ),
    );
  }
}

class _WhyCard extends StatelessWidget {
  final (IconData, String, String) item;
  final Color primary;
  const _WhyCard({required this.item, required this.primary});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: primary.withValues(alpha: 0.1), shape: BoxShape.circle),
          child: Icon(item.$1, color: primary, size: 32),
        ),
        const SizedBox(height: 12),
        Text(item.$2, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        Text(item.$3, textAlign: TextAlign.center, style: const TextStyle(fontSize: 13, color: AppColors.herbTextLight, height: 1.5)),
      ],
    );
  }
}

class _TestimonialsSection extends StatelessWidget {
  final Color primary;
  const _TestimonialsSection({required this.primary});

  static const _reviews = [
    ('Priya Sharma', 'The Kumkumadi Face Oil is absolutely magical! My skin has never looked better. Highly recommend.', 5),
    ('Rahul Verma', 'Triphala Churna has improved my digestion significantly. Will definitely reorder.', 5),
    ('Anita Patel', 'Love the Brahmi Hair Oil. My hair fall has reduced drastically in just 3 weeks!', 4),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    return Container(
      color: AppColors.herbCategoryBg,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 60, vertical: 56),
      child: Column(
        children: [
          SectionHeader(title: 'What Our Customers Say', accentColor: primary),
          const SizedBox(height: 32),
          isMobile
              ? Column(children: _reviews.map((r) => Padding(padding: const EdgeInsets.only(bottom: 16), child: _ReviewCard(review: r, primary: primary))).toList())
              : Row(
                  children: _reviews.map((r) => Expanded(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: _ReviewCard(review: r, primary: primary)))).toList(),
                ),
        ],
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final (String, String, int) review;
  final Color primary;
  const _ReviewCard({required this.review, required this.primary});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 10, offset: const Offset(0, 4))]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: List.generate(review.$3, (_) => Icon(Icons.star, color: AppColors.herbAccent, size: 16))),
          const SizedBox(height: 10),
          Text('"${review.$2}"', style: const TextStyle(fontSize: 13, height: 1.6, color: AppColors.herbTextLight)),
          const SizedBox(height: 12),
          Text('— ${review.$1}', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: primary)),
        ],
      ),
    );
  }
}

class _NewsletterSection extends StatelessWidget {
  final Color primary;
  final List<Color> gradientColors;
  const _NewsletterSection({required this.primary, required this.gradientColors});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 80, vertical: 56),
      decoration: BoxDecoration(gradient: LinearGradient(colors: gradientColors, begin: Alignment.topLeft, end: Alignment.bottomRight)),
      child: Column(
        children: [
          Text('Stay Connected with Nature', textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: isMobile ? 22 : 32, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text('Subscribe for exclusive offers, wellness tips & new arrivals',
              textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 15)),
          const SizedBox(height: 28),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Enter your email', filled: true, fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.horizontal(left: Radius.circular(4)),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.herbAccent, foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.horizontal(right: Radius.circular(4))),
                    elevation: 0,
                  ),
                  child: const Text('Subscribe', style: TextStyle(fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
