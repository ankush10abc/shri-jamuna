import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../shared/widgets/app_header.dart';
import '../../../../shared/widgets/app_footer.dart';
import '../../../../shared/layout/responsive_layout.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/config/app_constants.dart';

class HerbalsBlogPage extends StatefulWidget {
  const HerbalsBlogPage({super.key});

  @override
  State<HerbalsBlogPage> createState() => _HerbalsBlogPageState();
}

class _HerbalsBlogPageState extends State<HerbalsBlogPage> {
  String _selectedTag = 'All';

  static const _tags = ['All', 'Ayurveda', 'Skincare', 'Hair Care', 'Wellness', 'Recipes', 'Lifestyle'];

  static const _posts = [
    _BlogPost(
      id: 'b1',
      title: '10 Ayurvedic Herbs Every Home Should Have',
      excerpt: 'From Tulsi to Ashwagandha, discover the essential herbs that form the backbone of Ayurvedic wellness and how to use them daily.',
      imageUrl: 'https://images.unsplash.com/photo-1506126613408-eca07ce68773?w=800',
      author: 'Dr. Priya Sharma',
      date: 'Dec 15, 2024',
      readTime: '5 min read',
      tag: 'Ayurveda',
      featured: true,
    ),
    _BlogPost(
      id: 'b2',
      title: 'The Complete Guide to Kumkumadi Oil for Glowing Skin',
      excerpt: 'Learn how this ancient Ayurvedic formulation with 26 rare herbs can transform your skincare routine and give you radiant, youthful skin.',
      imageUrl: 'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=800',
      author: 'Ananya Verma',
      date: 'Dec 10, 2024',
      readTime: '7 min read',
      tag: 'Skincare',
      featured: false,
    ),
    _BlogPost(
      id: 'b3',
      title: 'Brahmi Hair Oil: The Secret to Thick, Lustrous Hair',
      excerpt: 'Discover how Brahmi, Bhringraj and Amla work together to strengthen hair roots, prevent hair fall and promote healthy growth.',
      imageUrl: 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?w=800',
      author: 'Kavita Nair',
      date: 'Dec 5, 2024',
      readTime: '6 min read',
      tag: 'Hair Care',
      featured: false,
    ),
    _BlogPost(
      id: 'b4',
      title: 'Ashwagandha: The Stress-Busting Adaptogen You Need',
      excerpt: 'Modern life is stressful. Find out how this ancient root can help you manage anxiety, improve sleep and boost your overall vitality.',
      imageUrl: 'https://images.unsplash.com/photo-1512069772995-ec65ed45afd6?w=800',
      author: 'Dr. Rajesh Kumar',
      date: 'Nov 28, 2024',
      readTime: '8 min read',
      tag: 'Wellness',
      featured: false,
    ),
    _BlogPost(
      id: 'b5',
      title: 'Golden Milk: The Turmeric Latte Recipe for Immunity',
      excerpt: 'This warming, anti-inflammatory drink has been used in India for centuries. Here\'s the authentic recipe and the science behind it.',
      imageUrl: 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=800',
      author: 'Meera Joshi',
      date: 'Nov 20, 2024',
      readTime: '4 min read',
      tag: 'Recipes',
      featured: false,
    ),
    _BlogPost(
      id: 'b6',
      title: 'Morning Ayurvedic Rituals for a Healthier You',
      excerpt: 'Start your day the Ayurvedic way. From oil pulling to tongue scraping, these simple morning practices can transform your health.',
      imageUrl: 'https://images.unsplash.com/photo-1515377905703-c4788e51af15?w=800',
      author: 'Sunita Patel',
      date: 'Nov 15, 2024',
      readTime: '6 min read',
      tag: 'Lifestyle',
      featured: false,
    ),
    _BlogPost(
      id: 'b7',
      title: 'Neem: Nature\'s Most Powerful Antibacterial Herb',
      excerpt: 'Neem has been called the "village pharmacy" of India. Explore its incredible range of benefits for skin, hair and overall health.',
      imageUrl: 'https://images.unsplash.com/photo-1556228578-8c89e6adf883?w=800',
      author: 'Dr. Priya Sharma',
      date: 'Nov 8, 2024',
      readTime: '5 min read',
      tag: 'Ayurveda',
      featured: false,
    ),
    _BlogPost(
      id: 'b8',
      title: 'DIY Herbal Face Masks for Every Skin Type',
      excerpt: 'Create effective, natural face masks at home using ingredients from your kitchen. Recipes for oily, dry, combination and sensitive skin.',
      imageUrl: 'https://images.unsplash.com/photo-1608571423902-eed4a5ad8108?w=800',
      author: 'Ananya Verma',
      date: 'Nov 1, 2024',
      readTime: '7 min read',
      tag: 'Skincare',
      featured: false,
    ),
  ];

  List<_BlogPost> get _filtered => _selectedTag == 'All'
      ? _posts
      : _posts.where((p) => p.tag == _selectedTag).toList();

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    final featured = _posts.firstWhere((p) => p.featured);
    final regular = _filtered.where((p) => !p.featured).toList();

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
              crossAxisAlignment: CrossAxisAlignment.start,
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
                    Row(children: [
                      GestureDetector(
                        onTap: () => context.go('/shree_jamuna_herbals'),
                        child: const Text('Home', style: TextStyle(color: Colors.white70, fontSize: 13)),
                      ),
                      const Text(' / ', style: TextStyle(color: Colors.white38, fontSize: 13)),
                      const Text('Blog', style: TextStyle(color: Colors.white, fontSize: 13)),
                    ]),
                    const SizedBox(height: 16),
                    const Text('Wellness Journal',
                        style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    const Text('Ayurvedic wisdom, wellness tips and natural living guides',
                        style: TextStyle(color: Colors.white70, fontSize: 15)),
                  ]),
                ),

                // Featured post
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 60, vertical: 40),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: AppColors.herbPrimary, borderRadius: BorderRadius.circular(4)),
                        child: const Text('Featured', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
                      ),
                    ]),
                    const SizedBox(height: 16),
                    _FeaturedPostCard(post: featured, isMobile: isMobile),
                  ]),
                ),

                // Tag filter
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 60),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _tags.map((tag) => Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: GestureDetector(
                          onTap: () => setState(() => _selectedTag = tag),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: _selectedTag == tag ? AppColors.herbPrimary : Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: _selectedTag == tag ? AppColors.herbPrimary : AppColors.herbDivider,
                              ),
                            ),
                            child: Text(tag,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: _selectedTag == tag ? Colors.white : AppColors.herbText,
                                )),
                          ),
                        ),
                      )).toList(),
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                // Blog grid
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 60),
                  child: regular.isEmpty
                      ? const Center(
                          child: Padding(
                            padding: EdgeInsets.all(40),
                            child: Text('No posts in this category yet.',
                                style: TextStyle(color: AppColors.herbTextLight, fontSize: 15)),
                          ),
                        )
                      : _BlogGrid(posts: regular, isMobile: isMobile),
                ),

                const SizedBox(height: 48),

                // Newsletter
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
                    Text('Never Miss a Wellness Tip',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white, fontSize: isMobile ? 22 : 30, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    Text('Subscribe to our newsletter for weekly Ayurvedic insights',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 15)),
                    const SizedBox(height: 28),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 480),
                      child: Row(children: [
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'Enter your email',
                              filled: true,
                              fillColor: Colors.white,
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
                            backgroundColor: AppColors.herbAccent,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.horizontal(right: Radius.circular(4)),
                            ),
                            elevation: 0,
                          ),
                          child: const Text('Subscribe', style: TextStyle(fontWeight: FontWeight.w600)),
                        ),
                      ]),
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

class _BlogPost {
  final String id, title, excerpt, imageUrl, author, date, readTime, tag;
  final bool featured;
  const _BlogPost({
    required this.id, required this.title, required this.excerpt,
    required this.imageUrl, required this.author, required this.date,
    required this.readTime, required this.tag, this.featured = false,
  });
}

class _FeaturedPostCard extends StatelessWidget {
  final _BlogPost post;
  final bool isMobile;
  const _FeaturedPostCard({required this.post, required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 16, offset: const Offset(0, 4))],
      ),
      child: isMobile
          ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              _PostImage(imageUrl: post.imageUrl, height: 220, tag: post.tag),
              _PostBody(post: post, isFeatured: true),
            ])
          : Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(child: _PostImage(imageUrl: post.imageUrl, height: 320, tag: post.tag, leftOnly: true)),
              Expanded(child: _PostBody(post: post, isFeatured: true)),
            ]),
    );
  }
}

class _PostImage extends StatelessWidget {
  final String imageUrl, tag;
  final double height;
  final bool leftOnly;
  const _PostImage({required this.imageUrl, required this.height, required this.tag, this.leftOnly = false});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: leftOnly
          ? const BorderRadius.horizontal(left: Radius.circular(16))
          : const BorderRadius.vertical(top: Radius.circular(16)),
      child: Stack(children: [
        SizedBox(
          height: height,
          width: double.infinity,
          child: Image.network(imageUrl, fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(color: AppColors.herbCategoryBg,
                  child: const Icon(Icons.article_outlined, size: 60, color: AppColors.herbPrimary))),
        ),
        Positioned(
          top: 12, left: 12,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: AppColors.herbPrimary, borderRadius: BorderRadius.circular(4)),
            child: Text(tag, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
          ),
        ),
      ]),
    );
  }
}

class _PostBody extends StatelessWidget {
  final _BlogPost post;
  final bool isFeatured;
  const _PostBody({required this.post, this.isFeatured = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Icon(Icons.person_outline, size: 14, color: AppColors.herbTextLight),
          const SizedBox(width: 4),
          Text(post.author, style: const TextStyle(fontSize: 12, color: AppColors.herbTextLight)),
          const SizedBox(width: 12),
          const Icon(Icons.calendar_today_outlined, size: 14, color: AppColors.herbTextLight),
          const SizedBox(width: 4),
          Text(post.date, style: const TextStyle(fontSize: 12, color: AppColors.herbTextLight)),
          const SizedBox(width: 12),
          const Icon(Icons.access_time_outlined, size: 14, color: AppColors.herbTextLight),
          const SizedBox(width: 4),
          Text(post.readTime, style: const TextStyle(fontSize: 12, color: AppColors.herbTextLight)),
        ]),
        const SizedBox(height: 12),
        Text(post.title,
            style: TextStyle(
              fontSize: isFeatured ? 20 : 16,
              fontWeight: FontWeight.w700,
              color: AppColors.herbText,
              height: 1.3,
            )),
        const SizedBox(height: 10),
        Text(post.excerpt,
            maxLines: isFeatured ? 4 : 3,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 13, color: AppColors.herbTextLight, height: 1.6)),
        const SizedBox(height: 16),
        TextButton.icon(
          onPressed: () {},
          icon: const Text('Read More', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.herbPrimary)),
          label: const Icon(Icons.arrow_forward, size: 14, color: AppColors.herbPrimary),
          style: TextButton.styleFrom(padding: EdgeInsets.zero),
        ),
      ]),
    );
  }
}

class _BlogGrid extends StatelessWidget {
  final List<_BlogPost> posts;
  final bool isMobile;
  const _BlogGrid({required this.posts, required this.isMobile});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final cols = w < 600 ? 1 : w < 1024 ? 2 : 3;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: cols,
        crossAxisSpacing: 24,
        mainAxisSpacing: 24,
        childAspectRatio: cols == 1 ? 1.6 : 0.78,
      ),
      itemCount: posts.length,
      itemBuilder: (_, i) => _BlogCard(post: posts[i]),
    );
  }
}

class _BlogCard extends StatefulWidget {
  final _BlogPost post;
  const _BlogCard({required this.post});

  @override
  State<_BlogCard> createState() => _BlogCardState();
}

class _BlogCardState extends State<_BlogCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () {},
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: _hovered ? 0.12 : 0.06),
                blurRadius: _hovered ? 20 : 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _PostImage(imageUrl: widget.post.imageUrl, height: 180, tag: widget.post.tag),
            Expanded(child: _PostBody(post: widget.post)),
          ]),
        ),
      ),
    );
  }
}
