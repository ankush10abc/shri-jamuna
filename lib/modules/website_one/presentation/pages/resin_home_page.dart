import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../shared/layout/responsive_layout.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/config/app_constants.dart';
import '../widgets/resin_header.dart';
import '../widgets/resin_footer.dart';
import '../../data/resin_data.dart';

class ResinHomePage extends StatelessWidget {
  const ResinHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true, floating: true, snap: true,
            toolbarHeight: 0, collapsedHeight: 70, expandedHeight: 0,
            flexibleSpace: ResinHeader(onNavTap: (r) => context.go(r)),
          ),
          SliverToBoxAdapter(
            child: Column(
              children: [
                _HeroSection(isMobile: isMobile),
                _StatsBar(isMobile: isMobile),
                _ProductRangeSection(isMobile: isMobile, onTap: () => context.go('/shree_jamuna_resin/products')),
                _IndustriesSection(isMobile: isMobile),
                _WhyUsSection(isMobile: isMobile),
                _AboutSnippet(isMobile: isMobile, onTap: () => context.go('/shree_jamuna_resin/about')),
                _EnquiryCta(isMobile: isMobile, onTap: () => context.go('/shree_jamuna_resin/contact')),
                const ResinFooter(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Hero ──────────────────────────────────────────────────────────────────────
class _HeroSection extends StatelessWidget {
  final bool isMobile;
  const _HeroSection({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          width: double.infinity,
          height: isMobile ? 380 : 560,
          child: Image.network(
            'https://images.unsplash.com/photo-1581092918056-0c4c3acd3789?w=1600',
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF1A237E), Color(0xFF283593)],
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                ),
              ),
            ),
          ),
        ),
        Container(
          width: double.infinity,
          height: isMobile ? 380 : 560,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFF0D1B4B).withValues(alpha: 0.88),
                const Color(0xFF1A237E).withValues(alpha: 0.6),
              ],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
        ),
        Positioned.fill(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 80),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.resinAccent.withValues(alpha: 0.8)),
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: Text('ISO 9001:2015 Certified Manufacturer',
                      style: TextStyle(color: AppColors.resinAccent, fontSize: isMobile ? 11 : 13, fontWeight: FontWeight.w600, letterSpacing: 1)),
                ),
                const SizedBox(height: 20),
                Text(
                  isMobile ? 'Industrial\nResin Solutions' : 'Industrial Resin\nSolutions for Every\nApplication',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: isMobile ? 32 : 52,
                    fontWeight: FontWeight.w800,
                    height: 1.15,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Manufacturer & supplier of high-performance Epoxy, Polyester,\nAlkyd, Phenolic and Acrylic resins for industrial applications.',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.82),
                    fontSize: isMobile ? 13 : 16,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 32),
                Wrap(
                  spacing: 16,
                  runSpacing: 12,
                  children: [
                    _HeroBtn(
                      label: 'Explore Products',
                      filled: true,
                      onTap: () => context.go('/shree_jamuna_resin/products'),
                    ),
                    _HeroBtn(
                      label: 'Send Enquiry',
                      filled: false,
                      onTap: () => context.go('/shree_jamuna_resin/contact'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _HeroBtn extends StatelessWidget {
  final String label;
  final bool filled;
  final VoidCallback onTap;
  const _HeroBtn({required this.label, required this.filled, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 13),
        decoration: BoxDecoration(
          color: filled ? AppColors.resinAccent : Colors.transparent,
          border: Border.all(color: filled ? AppColors.resinAccent : Colors.white.withValues(alpha: 0.7)),
          borderRadius: BorderRadius.circular(3),
        ),
        child: Text(label,
            style: TextStyle(
              color: filled ? Colors.white : Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
            )),
      ),
    );
  }
}

// ── Stats Bar ─────────────────────────────────────────────────────────────────
class _StatsBar extends StatelessWidget {
  final bool isMobile;
  const _StatsBar({required this.isMobile});

  static const _stats = [
    ('25+', 'Years Experience'),
    ('500+', 'Product Grades'),
    ('1000+', 'Clients Served'),
    ('50+', 'Countries Exported'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.resinPrimary,
      padding: EdgeInsets.symmetric(vertical: 28, horizontal: isMobile ? 20 : 80),
      child: isMobile
          ? GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 2.4,
              children: _stats.map(_buildStat).toList(),
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: _stats.map(_buildStat).toList(),
            ),
    );
  }

  Widget _buildStat((String, String) s) {
    return Column(mainAxisSize: MainAxisSize.min, children: [
      Text(s.$1, style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w800)),
      const SizedBox(height: 4),
      Text(s.$2, style: TextStyle(color: Colors.white.withValues(alpha: 0.75), fontSize: 13, fontWeight: FontWeight.w500)),
    ]);
  }
}

// ── Product Range ─────────────────────────────────────────────────────────────
class _ProductRangeSection extends StatelessWidget {
  final bool isMobile;
  final VoidCallback onTap;
  const _ProductRangeSection({required this.isMobile, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 80, vertical: 60),
      child: Column(children: [
        _SectionTitle(title: 'Our Product Range', subtitle: 'High-performance resin systems engineered for demanding industrial applications'),
        const SizedBox(height: 40),
        GridView.count(
          crossAxisCount: isMobile ? 2 : 3,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
          childAspectRatio: isMobile ? 1.1 : 1.3,
          children: ResinData.categories.map((cat) => _ProductCategoryCard(
            name: cat.name,
            imageUrl: cat.imageUrl,
            count: cat.productCount,
            onTap: onTap,
          )).toList(),
        ),
        const SizedBox(height: 36),
        OutlinedButton(
          onPressed: onTap,
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.resinPrimary,
            side: const BorderSide(color: AppColors.resinPrimary, width: 1.5),
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
          ),
          child: const Text('View All Products', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
        ),
      ]),
    );
  }
}

class _ProductCategoryCard extends StatefulWidget {
  final String name, imageUrl;
  final int count;
  final VoidCallback onTap;
  const _ProductCategoryCard({required this.name, required this.imageUrl, required this.count, required this.onTap});

  @override
  State<_ProductCategoryCard> createState() => _ProductCategoryCardState();
}

class _ProductCategoryCardState extends State<_ProductCategoryCard> {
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
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: _hovered ? AppColors.resinPrimary : const Color(0xFFE0E0E0)),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: _hovered ? 0.1 : 0.04), blurRadius: _hovered ? 16 : 6)],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
                  child: Stack(fit: StackFit.expand, children: [
                    Image.network(widget.imageUrl, fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(color: const Color(0xFFEEF2FF))),
                    Container(color: AppColors.resinPrimary.withValues(alpha: _hovered ? 0.55 : 0.35)),
                  ]),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(widget.name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF1A1A2E))),
                  const SizedBox(height: 3),
                  Text('${widget.count} Grades', style: const TextStyle(fontSize: 11, color: AppColors.resinTextLight)),
                ]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Industries ────────────────────────────────────────────────────────────────
class _IndustriesSection extends StatelessWidget {
  final bool isMobile;
  const _IndustriesSection({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF0F4FF),
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 80, vertical: 60),
      child: Column(children: [
        _SectionTitle(title: 'Industries We Serve', subtitle: 'Our resins are trusted across a wide spectrum of industries worldwide'),
        const SizedBox(height: 40),
        GridView.count(
          crossAxisCount: isMobile ? 2 : 4,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: isMobile ? 1.4 : 1.6,
          children: ResinData.industries.map((ind) => _IndustryCard(industry: ind)).toList(),
        ),
      ]),
    );
  }
}

class _IndustryCard extends StatefulWidget {
  final dynamic industry;
  const _IndustryCard({required this.industry});

  @override
  State<_IndustryCard> createState() => _IndustryCardState();
}

class _IndustryCardState extends State<_IndustryCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _hovered ? AppColors.resinPrimary : Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8)],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(widget.industry.icon,
                size: 32,
                color: _hovered ? Colors.white : AppColors.resinPrimary),
            const SizedBox(height: 10),
            Text(widget.industry.name,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: _hovered ? Colors.white : const Color(0xFF1A1A2E),
                )),
          ],
        ),
      ),
    );
  }
}

// ── Why Us ────────────────────────────────────────────────────────────────────
class _WhyUsSection extends StatelessWidget {
  final bool isMobile;
  const _WhyUsSection({required this.isMobile});

  static const _points = [
    (Icons.verified_outlined, 'ISO 9001:2015 Certified', 'Stringent quality management systems ensuring consistent product quality batch after batch.'),
    (Icons.science_outlined, 'In-House R&D', 'Dedicated research and development team continuously innovating new resin formulations.'),
    (Icons.local_shipping_outlined, 'Pan India Delivery', 'Reliable logistics network ensuring timely delivery across all major industrial hubs.'),
    (Icons.support_agent_outlined, 'Technical Support', 'Expert technical team providing application support, troubleshooting and formulation guidance.'),
    (Icons.inventory_2_outlined, 'Bulk Supply', 'Capacity to supply in drums, IBCs and bulk tankers for large-scale industrial requirements.'),
    (Icons.public_outlined, 'Export Ready', 'Experienced in international trade with export documentation and compliance support.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 80, vertical: 60),
      child: Column(children: [
        _SectionTitle(title: 'Why Choose Shri Jamuna Resin?', subtitle: 'Trusted by leading manufacturers across India and abroad'),
        const SizedBox(height: 40),
        GridView.count(
          crossAxisCount: isMobile ? 1 : 3,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 24,
          mainAxisSpacing: 24,
          childAspectRatio: isMobile ? 4 : 2.2,
          children: _points.map((p) => _WhyCard(icon: p.$1, title: p.$2, desc: p.$3)).toList(),
        ),
      ]),
    );
  }
}

class _WhyCard extends StatelessWidget {
  final IconData icon;
  final String title, desc;
  const _WhyCard({required this.icon, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFFEEF2FF),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppColors.resinPrimary, size: 22),
      ),
      const SizedBox(width: 14),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF1A1A2E))),
        const SizedBox(height: 4),
        Text(desc, style: const TextStyle(fontSize: 12, color: AppColors.resinTextLight, height: 1.5)),
      ])),
    ]);
  }
}

// ── About Snippet ─────────────────────────────────────────────────────────────
class _AboutSnippet extends StatelessWidget {
  final bool isMobile;
  final VoidCallback onTap;
  const _AboutSnippet({required this.isMobile, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF0D1B4B),
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 80, vertical: 60),
      child: isMobile
          ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              _AboutText(onTap: onTap),
              const SizedBox(height: 32),
              _AboutImage(),
            ])
          : Row(children: [
              Expanded(child: _AboutText(onTap: onTap)),
              const SizedBox(width: 60),
              Expanded(child: _AboutImage()),
            ]),
    );
  }
}

class _AboutText extends StatelessWidget {
  final VoidCallback onTap;
  const _AboutText({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(width: 40, height: 3, color: AppColors.resinAccent),
      const SizedBox(height: 16),
      const Text('About Shri Jamuna Resin',
          style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800, height: 1.2)),
      const SizedBox(height: 16),
      Text(
        'Established in 1999, Shri Jamuna Resin is a leading manufacturer and supplier of specialty resins for the Indian and global market. Our state-of-the-art manufacturing facility in Gujarat is equipped with modern reactors and quality control laboratories.',
        style: TextStyle(color: Colors.white.withValues(alpha: 0.75), fontSize: 14, height: 1.7),
      ),
      const SizedBox(height: 12),
      Text(
        'We serve over 1,000 clients across paints, coatings, composites, electrical, construction and automotive industries with a comprehensive portfolio of over 500 resin grades.',
        style: TextStyle(color: Colors.white.withValues(alpha: 0.75), fontSize: 14, height: 1.7),
      ),
      const SizedBox(height: 28),
      GestureDetector(
        onTap: onTap,
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          const Text('Read More About Us', style: TextStyle(color: AppColors.resinAccent, fontSize: 14, fontWeight: FontWeight.w700)),
          const SizedBox(width: 8),
          const Icon(Icons.arrow_forward, color: AppColors.resinAccent, size: 16),
        ]),
      ),
    ]);
  }
}

class _AboutImage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: AspectRatio(
        aspectRatio: 4 / 3,
        child: Image.network(
          'https://images.unsplash.com/photo-1565193566173-7a0ee3dbe261?w=800',
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(color: const Color(0xFF1A237E)),
        ),
      ),
    );
  }
}

// ── Enquiry CTA ───────────────────────────────────────────────────────────────
class _EnquiryCta extends StatelessWidget {
  final bool isMobile;
  final VoidCallback onTap;
  const _EnquiryCta({required this.isMobile, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.resinAccent,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 80, vertical: 48),
      child: isMobile
          ? Column(children: [
              const Text('Looking for a Specific Resin Grade?',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
              const SizedBox(height: 10),
              Text('Contact our technical team for product recommendations, samples and pricing.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 14)),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: onTap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: AppColors.resinAccent,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
                ),
                child: const Text('Send Enquiry Now', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
              ),
            ])
          : Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Looking for a Specific Resin Grade?',
                    style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                Text('Contact our technical team for product recommendations, samples and pricing.',
                    style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 15)),
              ])),
              const SizedBox(width: 40),
              ElevatedButton(
                onPressed: onTap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: AppColors.resinAccent,
                  padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
                ),
                child: const Text('Send Enquiry Now', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
              ),
            ]),
    );
  }
}

// ── Shared ────────────────────────────────────────────────────────────────────
class _SectionTitle extends StatelessWidget {
  final String title, subtitle;
  const _SectionTitle({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text(title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Color(0xFF1A1A2E))),
      const SizedBox(height: 6),
      Container(width: 48, height: 3, color: AppColors.resinAccent),
      const SizedBox(height: 12),
      Text(subtitle,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 14, color: AppColors.resinTextLight, height: 1.5)),
    ]);
  }
}
