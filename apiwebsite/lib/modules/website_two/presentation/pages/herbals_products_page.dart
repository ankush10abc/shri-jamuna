import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../shared/widgets/app_header.dart';
import '../../../../shared/widgets/app_footer.dart';
import '../../../../shared/widgets/product_card.dart';
import '../../../../shared/layout/responsive_layout.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/config/app_constants.dart';
import '../../data/herbals_data.dart';
import '../../../../shared/models/product_model.dart';

class HerbalsProductsPage extends StatefulWidget {
  final String? categoryFilter;
  const HerbalsProductsPage({super.key, this.categoryFilter});

  @override
  State<HerbalsProductsPage> createState() => _HerbalsProductsPageState();
}

class _HerbalsProductsPageState extends State<HerbalsProductsPage> {
  String _selectedCategory = 'all';
  String _sortBy = 'popular';

  @override
  void initState() {
    super.initState();
    if (widget.categoryFilter != null) _selectedCategory = widget.categoryFilter!;
  }

  List<ProductModel> get _filtered {
    var list = HerbalsData.products.toList();
    if (_selectedCategory != 'all') list = list.where((p) => p.category == _selectedCategory).toList();
    if (_sortBy == 'price_low') list.sort((a, b) => a.price.compareTo(b.price));
    else if (_sortBy == 'price_high') list.sort((a, b) => b.price.compareTo(a.price));
    else if (_sortBy == 'rating') list.sort((a, b) => b.rating.compareTo(a.rating));
    else list.sort((a, b) => b.reviewCount.compareTo(a.reviewCount));
    return list;
  }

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
              AppHeader(logoText: 'Shree Jamuna Herbals', navItems: AppConstants.herbalsNavItems,
                  primaryColor: AppColors.herbPrimary, onNavTap: (r) => context.go(r)),
              const Divider(height: 1, color: AppColors.herbDivider),
            ]),
          ),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Page header
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 60, vertical: 32),
                  color: AppColors.herbCategoryBg,
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Our Products', style: Theme.of(context).textTheme.displayMedium),
                    const SizedBox(height: 6),
                    Text('Discover our range of pure Ayurvedic & herbal products',
                        style: const TextStyle(color: AppColors.herbTextLight, fontSize: 15)),
                  ]),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 60, vertical: 32),
                  child: isMobile
                      ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          _CategoryFilter(selected: _selectedCategory, onSelect: (c) => setState(() => _selectedCategory = c), primary: AppColors.herbPrimary),
                          const SizedBox(height: 16),
                          _SortBar(sortBy: _sortBy, onSort: (s) => setState(() => _sortBy = s), primary: AppColors.herbPrimary, count: _filtered.length),
                          const SizedBox(height: 24),
                          _Grid(products: _filtered, primary: AppColors.herbPrimary, onTap: (id) => context.go('/shree_jamuna_herbals/products/$id')),
                        ])
                      : Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 220,
                              child: _CategoryFilter(selected: _selectedCategory, onSelect: (c) => setState(() => _selectedCategory = c), primary: AppColors.herbPrimary),
                            ),
                            const SizedBox(width: 32),
                            Expanded(
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                _SortBar(sortBy: _sortBy, onSort: (s) => setState(() => _sortBy = s), primary: AppColors.herbPrimary, count: _filtered.length),
                                const SizedBox(height: 24),
                                _Grid(products: _filtered, primary: AppColors.herbPrimary, onTap: (id) => context.go('/shree_jamuna_herbals/products/$id')),
                              ]),
                            ),
                          ],
                        ),
                ),
                AppFooter(
                  brandName: 'Shree Jamuna Herbals',
                  tagline: 'Pure Ayurvedic products for holistic wellness.',
                  bgColor: AppColors.herbFooterBg,
                  sections: [
                    FooterSection(title: 'Quick Links', links: [
                      FooterLink(label: 'Home', onTap: () => context.go('/shree_jamuna_herbals')),
                      FooterLink(label: 'Categories', onTap: () => context.go('/shree_jamuna_herbals/categories')),
                      FooterLink(label: 'About Us', onTap: () => context.go('/shree_jamuna_herbals/about')),
                      FooterLink(label: 'Contact', onTap: () => context.go('/shree_jamuna_herbals/contact')),
                    ]),
                    FooterSection(title: 'Contact', links: [
                      FooterLink(label: 'info@shreejamunherbals.com'),
                      FooterLink(label: '+91 98765 43210'),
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

class _CategoryFilter extends StatelessWidget {
  final String selected;
  final void Function(String) onSelect;
  final Color primary;
  const _CategoryFilter({required this.selected, required this.onSelect, required this.primary});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    final cats = [('all', 'All Products'), ...HerbalsData.categories.map((c) => (c.id, c.name))];
    if (isMobile) {
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: cats.map((c) => Padding(
            padding: const EdgeInsets.only(right: 8),
            child: _FilterChip(label: c.$2, selected: selected == c.$1, onTap: () => onSelect(c.$1), primary: primary),
          )).toList(),
        ),
      );
    }
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8)]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Categories', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          ...cats.map((c) => _SidebarCatItem(label: c.$2, selected: selected == c.$1, onTap: () => onSelect(c.$1), primary: primary)),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Color primary;
  const _FilterChip({required this.label, required this.selected, required this.onTap, required this.primary});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? primary : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? primary : AppColors.herbDivider),
        ),
        child: Text(label, style: TextStyle(fontSize: 13, color: selected ? Colors.white : AppColors.herbText, fontWeight: FontWeight.w500)),
      ),
    );
  }
}

class _SidebarCatItem extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Color primary;
  const _SidebarCatItem({required this.label, required this.selected, required this.onTap, required this.primary});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        margin: const EdgeInsets.only(bottom: 4),
        decoration: BoxDecoration(
          color: selected ? primary.withValues(alpha: 0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
          border: selected ? Border(left: BorderSide(color: primary, width: 3)) : null,
        ),
        child: Text(label, style: TextStyle(fontSize: 13, color: selected ? primary : AppColors.herbText, fontWeight: selected ? FontWeight.w600 : FontWeight.w400)),
      ),
    );
  }
}

class _SortBar extends StatelessWidget {
  final String sortBy;
  final void Function(String) onSort;
  final Color primary;
  final int count;
  const _SortBar({required this.sortBy, required this.onSort, required this.primary, required this.count});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('$count Products', style: const TextStyle(fontSize: 14, color: AppColors.herbTextLight)),
        DropdownButton<String>(
          value: sortBy,
          underline: const SizedBox(),
          style: const TextStyle(fontSize: 13, color: AppColors.herbText),
          items: const [
            DropdownMenuItem(value: 'popular', child: Text('Most Popular')),
            DropdownMenuItem(value: 'rating', child: Text('Top Rated')),
            DropdownMenuItem(value: 'price_low', child: Text('Price: Low to High')),
            DropdownMenuItem(value: 'price_high', child: Text('Price: High to Low')),
          ],
          onChanged: (v) { if (v != null) onSort(v); },
        ),
      ],
    );
  }
}

class _Grid extends StatelessWidget {
  final List<ProductModel> products;
  final Color primary;
  final void Function(String) onTap;
  const _Grid({required this.products, required this.primary, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final cols = w < 480 ? 2 : w < 768 ? 2 : 3;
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
          primaryColor: primary, badgeColor: primary,
          onTap: () => onTap(p.id),
        );
      },
    );
  }
}
