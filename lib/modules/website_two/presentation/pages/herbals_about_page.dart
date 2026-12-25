import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../shared/widgets/app_header.dart';
import '../../../../shared/widgets/app_footer.dart';
import '../../../../shared/layout/responsive_layout.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/config/app_constants.dart';

class HerbalsAboutPage extends StatelessWidget {
  const HerbalsAboutPage({super.key});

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
                // Hero
                Stack(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: isMobile ? 260 : 380,
                      child: Image.network(
                        'https://images.unsplash.com/photo-1506126613408-eca07ce68773?w=1400',
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(color: AppColors.herbCategoryBg),
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      height: isMobile ? 260 : 380,
                      color: Colors.black.withValues(alpha: 0.5),
                    ),
                    Positioned.fill(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                            GestureDetector(
                              onTap: () => context.go('/shree_jamuna_herbals'),
                              child: const Text('Home', style: TextStyle(color: Colors.white70, fontSize: 13)),
                            ),
                            const Text(' / ', style: TextStyle(color: Colors.white38, fontSize: 13)),
                            const Text('About Us', style: TextStyle(color: Colors.white, fontSize: 13)),
                          ]),
                          const SizedBox(height: 16),
                          Text('About Shri Jamuna',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: isMobile ? 28 : 44,
                                  fontWeight: FontWeight.w700)),
                          const SizedBox(height: 12),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 120),
                            child: Text(
                              'Rooted in Ayurvedic tradition, committed to your wellness',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.white70, fontSize: isMobile ? 14 : 17),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                // Our Story
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 80, vertical: 60),
                  child: isMobile
                      ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          _SectionLabel(label: 'Our Story'),
                          const SizedBox(height: 16),
                          _StoryText(),
                          const SizedBox(height: 32),
                          _StoryImage(),
                        ])
                      : Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            _SectionLabel(label: 'Our Story'),
                            const SizedBox(height: 16),
                            _StoryText(),
                          ])),
                          const SizedBox(width: 60),
                          Expanded(child: _StoryImage()),
                        ]),
                ),

                // Stats bar
                Container(
                  color: AppColors.herbPrimary,
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 80, vertical: 40),
                  child: isMobile
                      ? GridView.count(
                          crossAxisCount: 2,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          childAspectRatio: 2,
                          children: _statsItems.map(_buildStat).toList(),
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: _statsItems.map(_buildStat).toList(),
                        ),
                ),

                // Mission & Vision
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 80, vertical: 60),
                  child: isMobile
                      ? Column(children: [
                          _MissionCard(
                            icon: Icons.track_changes_outlined,
                            title: 'Our Mission',
                            text: 'To make authentic Ayurvedic wellness accessible to every household by delivering pure, effective and affordable herbal products rooted in ancient Indian wisdom.',
                          ),
                          const SizedBox(height: 20),
                          _MissionCard(
                            icon: Icons.visibility_outlined,
                            title: 'Our Vision',
                            text: 'To become India\'s most trusted Ayurvedic brand by 2030, empowering millions to live healthier, more natural lives through the power of herbs.',
                          ),
                        ])
                      : Row(children: [
                          Expanded(child: _MissionCard(
                            icon: Icons.track_changes_outlined,
                            title: 'Our Mission',
                            text: 'To make authentic Ayurvedic wellness accessible to every household by delivering pure, effective and affordable herbal products rooted in ancient Indian wisdom.',
                          )),
                          const SizedBox(width: 24),
                          Expanded(child: _MissionCard(
                            icon: Icons.visibility_outlined,
                            title: 'Our Vision',
                            text: 'To become India\'s most trusted Ayurvedic brand by 2030, empowering millions to live healthier, more natural lives through the power of herbs.',
                          )),
                        ]),
                ),

                // Values
                Container(
                  color: AppColors.herbCategoryBg,
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 80, vertical: 60),
                  child: Column(children: [
                    Text('Our Core Values', style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center),
                    const SizedBox(height: 6),
                    Center(child: Container(width: 48, height: 3, color: AppColors.herbPrimary)),
                    const SizedBox(height: 36),
                    _ValuesGrid(isMobile: isMobile),
                  ]),
                ),

                // Certifications
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 80, vertical: 60),
                  child: Column(children: [
                    Text('Certifications & Quality', style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center),
                    const SizedBox(height: 6),
                    Center(child: Container(width: 48, height: 3, color: AppColors.herbPrimary)),
                    const SizedBox(height: 32),
                    Wrap(
                      spacing: 20,
                      runSpacing: 20,
                      alignment: WrapAlignment.center,
                      children: _certifications.map((c) => _CertBadge(label: c.$1, icon: c.$2)).toList(),
                    ),
                  ]),
                ),

                // CTA
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 80, vertical: 56),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF1B5E20), Color(0xFF388E3C)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Column(children: [
                    Text('Experience the Shri Jamuna Difference',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white, fontSize: isMobile ? 22 : 30, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 12),
                    Text('Explore our complete range of Ayurvedic products',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 15)),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () => context.go('/shree_jamuna_herbals/products'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: AppColors.herbPrimary,
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                      ),
                      child: const Text('Shop Now', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                    ),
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
                      FooterLink(label: 'Blog', onTap: () => context.go('/shree_jamuna_herbals/blog')),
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

  static const _statsItems = [
    ('15+', 'Years of Experience'),
    ('500+', 'Herbal Products'),
    ('2L+', 'Happy Customers'),
    ('100%', 'Natural Ingredients'),
  ];

  static const _certifications = [
    ('AYUSH Certified', Icons.verified_outlined),
    ('GMP Certified', Icons.factory_outlined),
    ('ISO 9001:2015', Icons.workspace_premium_outlined),
    ('FSSAI Licensed', Icons.food_bank_outlined),
    ('Cruelty Free', Icons.pets_outlined),
    ('Organic Certified', Icons.eco_outlined),
  ];

  Widget _buildStat((String, String) stat) {
    return Column(mainAxisSize: MainAxisSize.min, children: [
      Text(stat.$1, style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w800)),
      const SizedBox(height: 4),
      Text(stat.$2, style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 13)),
    ]);
  }
}

class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height: 6),
      Container(width: 48, height: 3, color: AppColors.herbPrimary),
    ]);
  }
}

class _StoryText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      SizedBox(height: 20),
      Text(
        'Shri Jamuna was founded in 2010 with a simple yet powerful belief — that nature holds the answer to most of our health and wellness needs. What started as a small family venture in the foothills of the Himalayas has grown into one of India\'s most trusted Ayurvedic brands.',
        style: TextStyle(fontSize: 15, height: 1.8, color: AppColors.herbTextLight),
      ),
      SizedBox(height: 16),
      Text(
        'Our founder, inspired by generations of Ayurvedic knowledge passed down through the family, set out to bring authentic, unadulterated herbal products to modern households. Every product we create is a tribute to this ancient wisdom.',
        style: TextStyle(fontSize: 15, height: 1.8, color: AppColors.herbTextLight),
      ),
      SizedBox(height: 16),
      Text(
        'Today, we source our herbs directly from organic farms across India — from the tulsi fields of Madhya Pradesh to the ashwagandha farms of Rajasthan — ensuring the highest quality and purity in every product.',
        style: TextStyle(fontSize: 15, height: 1.8, color: AppColors.herbTextLight),
      ),
    ]);
  }
}

class _StoryImage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: AspectRatio(
        aspectRatio: 4 / 3,
        child: Image.network(
          'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=800',
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(
            color: AppColors.herbCategoryBg,
            child: const Icon(Icons.eco_outlined, size: 80, color: AppColors.herbPrimary),
          ),
        ),
      ),
    );
  }
}

class _MissionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;
  const _MissionCard({required this.icon, required this.title, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.herbDivider),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 12)],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.herbCategoryBg,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppColors.herbPrimary, size: 28),
        ),
        const SizedBox(height: 16),
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.herbText)),
        const SizedBox(height: 10),
        Text(text, style: const TextStyle(fontSize: 14, height: 1.7, color: AppColors.herbTextLight)),
      ]),
    );
  }
}

class _ValuesGrid extends StatelessWidget {
  final bool isMobile;
  const _ValuesGrid({required this.isMobile});

  static const _values = [
    (Icons.spa_outlined, 'Purity', 'No chemicals, no fillers — only nature\'s best'),
    (Icons.handshake_outlined, 'Integrity', 'Honest ingredients, honest pricing, always'),
    (Icons.favorite_outline, 'Care', 'Every product crafted with love and intention'),
    (Icons.public_outlined, 'Sustainability', 'Eco-friendly sourcing and packaging'),
    (Icons.science_outlined, 'Innovation', 'Ancient wisdom meets modern science'),
    (Icons.people_outline, 'Community', 'Supporting farmers and local communities'),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: isMobile ? 2 : 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 20,
      mainAxisSpacing: 20,
      childAspectRatio: isMobile ? 1.2 : 1.6,
      children: _values.map((v) => Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8)],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(v.$1, color: AppColors.herbPrimary, size: 26),
          const SizedBox(height: 10),
          Text(v.$2, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.herbText)),
          const SizedBox(height: 4),
          Text(v.$3, style: const TextStyle(fontSize: 12, color: AppColors.herbTextLight, height: 1.4)),
        ]),
      )).toList(),
    );
  }
}

class _CertBadge extends StatelessWidget {
  final String label;
  final IconData icon;
  const _CertBadge({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.herbDivider),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8)],
      ),
      child: Column(children: [
        Icon(icon, color: AppColors.herbPrimary, size: 32),
        const SizedBox(height: 10),
        Text(label, textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.herbText)),
      ]),
    );
  }
}
