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

class HerbalsProductDetailPage extends StatefulWidget {
  final String productId;
  const HerbalsProductDetailPage({super.key, required this.productId});

  @override
  State<HerbalsProductDetailPage> createState() => _HerbalsProductDetailPageState();
}

class _HerbalsProductDetailPageState extends State<HerbalsProductDetailPage> {
  int _selectedImage = 0;
  int _qty = 1;
  int _selectedTab = 0;

  ProductModel? get _product =>
      HerbalsData.products.where((p) => p.id == widget.productId).firstOrNull;

  List<ProductModel> get _related => HerbalsData.products
      .where((p) => p.id != widget.productId && p.category == (_product?.category ?? ''))
      .take(4)
      .toList();

  @override
  Widget build(BuildContext context) {
    final p = _product;
    if (p == null) {
      return Scaffold(
        body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Text('Product not found', style: TextStyle(fontSize: 18)),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: () => context.go('/shree_jamuna_herbals/products'), child: const Text('Back to Products')),
        ])),
      );
    }
    final isMobile = ResponsiveLayout.isMobile(context);
    final images = p.images.isNotEmpty ? p.images : [p.imageUrl];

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
              children: [
                // Breadcrumb
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 60, vertical: 16),
                  child: Row(children: [
                    GestureDetector(onTap: () => context.go('/shree_jamuna_herbals'), child: const Text('Home', style: TextStyle(color: AppColors.herbPrimary, fontSize: 13))),
                    const Text(' / ', style: TextStyle(color: AppColors.herbTextLight, fontSize: 13)),
                    GestureDetector(onTap: () => context.go('/shree_jamuna_herbals/products'), child: const Text('Products', style: TextStyle(color: AppColors.herbPrimary, fontSize: 13))),
                    const Text(' / ', style: TextStyle(color: AppColors.herbTextLight, fontSize: 13)),
                    Flexible(child: Text(p.name, style: const TextStyle(color: AppColors.herbTextLight, fontSize: 13), overflow: TextOverflow.ellipsis)),
                  ]),
                ),
                // Product detail
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 60),
                  child: isMobile
                      ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          _ImageGallery(images: images, selected: _selectedImage, onSelect: (i) => setState(() => _selectedImage = i)),
                          const SizedBox(height: 24),
                          _ProductInfo(product: p, qty: _qty, onQtyChange: (q) => setState(() => _qty = q), primary: AppColors.herbPrimary, accent: AppColors.herbAccent),
                        ])
                      : Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: _ImageGallery(images: images, selected: _selectedImage, onSelect: (i) => setState(() => _selectedImage = i))),
                            const SizedBox(width: 48),
                            Expanded(child: _ProductInfo(product: p, qty: _qty, onQtyChange: (q) => setState(() => _qty = q), primary: AppColors.herbPrimary, accent: AppColors.herbAccent)),
                          ],
                        ),
                ),
                // Tabs
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 60, vertical: 40),
                  child: _ProductTabs(product: p, selectedTab: _selectedTab, onTabChange: (t) => setState(() => _selectedTab = t), primary: AppColors.herbPrimary),
                ),
                // Related products
                if (_related.isNotEmpty)
                  Container(
                    color: const Color(0xFFF1F8F1),
                    padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 60, vertical: 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('You May Also Like', style: Theme.of(context).textTheme.headlineMedium),
                        const SizedBox(height: 6),
                        Container(width: 48, height: 3, color: AppColors.herbPrimary),
                        const SizedBox(height: 24),
                        _RelatedGrid(products: _related, primary: AppColors.herbPrimary,
                            onTap: (id) => context.go('/shree_jamuna_herbals/products/$id')),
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
                      FooterLink(label: 'Products', onTap: () => context.go('/shree_jamuna_herbals/products')),
                    ]),
                    FooterSection(title: 'Contact', links: [FooterLink(label: '+91 98765 43210')]),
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

class _ImageGallery extends StatelessWidget {
  final List<String> images;
  final int selected;
  final void Function(int) onSelect;
  const _ImageGallery({required this.images, required this.selected, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: AspectRatio(
            aspectRatio: 1,
            child: Image.network(images[selected], fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(color: AppColors.herbCategoryBg,
                    child: const Icon(Icons.eco_outlined, size: 80, color: AppColors.herbPrimary))),
          ),
        ),
        if (images.length > 1) ...[
          const SizedBox(height: 12),
          Row(
            children: images.asMap().entries.map((e) => GestureDetector(
              onTap: () => onSelect(e.key),
              child: Container(
                margin: const EdgeInsets.only(right: 8),
                width: 64, height: 64,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: selected == e.key ? AppColors.herbPrimary : AppColors.herbDivider, width: selected == e.key ? 2 : 1),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(7),
                  child: Image.network(e.value, fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(color: AppColors.herbCategoryBg)),
                ),
              ),
            )).toList(),
          ),
        ],
      ],
    );
  }
}

class _ProductInfo extends StatelessWidget {
  final ProductModel product;
  final int qty;
  final void Function(int) onQtyChange;
  final Color primary;
  final Color accent;
  const _ProductInfo({required this.product, required this.qty, required this.onQtyChange, required this.primary, required this.accent});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (product.badge != null)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: primary, borderRadius: BorderRadius.circular(4)),
            child: Text(product.badge!, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
          ),
        const SizedBox(height: 10),
        Text(product.name, style: Theme.of(context).textTheme.displayMedium),
        const SizedBox(height: 12),
        Row(children: [
          ...List.generate(5, (i) => Icon(i < product.rating.floor() ? Icons.star : Icons.star_border, color: accent, size: 18)),
          const SizedBox(width: 8),
          Text('${product.rating} (${product.reviewCount} reviews)', style: const TextStyle(fontSize: 13, color: AppColors.herbTextLight)),
        ]),
        const SizedBox(height: 16),
        Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text('₹${product.price.toStringAsFixed(0)}', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: primary)),
          if (product.originalPrice != null) ...[
            const SizedBox(width: 10),
            Text('₹${product.originalPrice!.toStringAsFixed(0)}',
                style: const TextStyle(fontSize: 16, decoration: TextDecoration.lineThrough, color: AppColors.herbTextLight)),
            const SizedBox(width: 8),
            Text('${(((product.originalPrice! - product.price) / product.originalPrice!) * 100).toStringAsFixed(0)}% OFF',
                style: const TextStyle(fontSize: 13, color: Colors.green, fontWeight: FontWeight.w600)),
          ],
        ]),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(4)),
          child: Text(product.inStock ? '✓ In Stock' : 'Out of Stock',
              style: TextStyle(fontSize: 12, color: product.inStock ? Colors.green : Colors.red, fontWeight: FontWeight.w600)),
        ),
        const SizedBox(height: 20),
        const Divider(),
        const SizedBox(height: 16),
        // Qty selector
        Row(children: [
          const Text('Quantity:', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          const SizedBox(width: 16),
          Container(
            decoration: BoxDecoration(border: Border.all(color: AppColors.herbDivider), borderRadius: BorderRadius.circular(6)),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              IconButton(icon: const Icon(Icons.remove, size: 16), onPressed: qty > 1 ? () => onQtyChange(qty - 1) : null),
              Text('$qty', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              IconButton(icon: const Icon(Icons.add, size: 16), onPressed: () => onQtyChange(qty + 1)),
            ]),
          ),
        ]),
        const SizedBox(height: 20),
        Row(children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.shopping_bag_outlined),
              label: const Text('Add to Cart', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
              style: ElevatedButton.styleFrom(backgroundColor: primary, foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6))),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            decoration: BoxDecoration(border: Border.all(color: primary), borderRadius: BorderRadius.circular(6)),
            child: IconButton(icon: Icon(Icons.favorite_border, color: primary), onPressed: () {}),
          ),
        ]),
        const SizedBox(height: 24),
        // Benefits
        if (product.benefits.isNotEmpty) ...[
          const Text('Key Benefits', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),
          ...product.benefits.map((b) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(children: [
              Icon(Icons.check_circle_outline, color: primary, size: 16),
              const SizedBox(width: 8),
              Text(b, style: const TextStyle(fontSize: 13)),
            ]),
          )),
        ],
      ],
    );
  }
}

class _ProductTabs extends StatelessWidget {
  final ProductModel product;
  final int selectedTab;
  final void Function(int) onTabChange;
  final Color primary;
  const _ProductTabs({required this.product, required this.selectedTab, required this.onTabChange, required this.primary});

  @override
  Widget build(BuildContext context) {
    final tabs = ['Description', 'How to Use', 'Reviews'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: tabs.asMap().entries.map((e) => GestureDetector(
            onTap: () => onTabChange(e.key),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: selectedTab == e.key ? primary : Colors.transparent, width: 2)),
              ),
              child: Text(e.value, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600,
                  color: selectedTab == e.key ? primary : AppColors.herbTextLight)),
            ),
          )).toList(),
        ),
        const Divider(height: 1),
        const SizedBox(height: 20),
        if (selectedTab == 0)
          Text(product.description, style: const TextStyle(fontSize: 14, height: 1.8, color: AppColors.herbTextLight)),
        if (selectedTab == 1)
          Text(product.usage ?? 'Usage instructions not available.', style: const TextStyle(fontSize: 14, height: 1.8, color: AppColors.herbTextLight)),
        if (selectedTab == 2)
          _ReviewsTab(product: product, primary: primary),
      ],
    );
  }
}

class _ReviewsTab extends StatelessWidget {
  final ProductModel product;
  final Color primary;
  const _ReviewsTab({required this.product, required this.primary});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          Text(product.rating.toString(), style: TextStyle(fontSize: 48, fontWeight: FontWeight.w800, color: primary)),
          const SizedBox(width: 16),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: List.generate(5, (i) => Icon(i < product.rating.floor() ? Icons.star : Icons.star_border, color: AppColors.herbAccent, size: 20))),
            Text('Based on ${product.reviewCount} reviews', style: const TextStyle(fontSize: 13, color: AppColors.herbTextLight)),
          ]),
        ]),
        const SizedBox(height: 20),
        const Text('Customer reviews are verified purchases.', style: TextStyle(fontSize: 13, color: AppColors.herbTextLight)),
      ],
    );
  }
}

class _RelatedGrid extends StatelessWidget {
  final List<ProductModel> products;
  final Color primary;
  final void Function(String) onTap;
  const _RelatedGrid({required this.products, required this.primary, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final cols = w < 480 ? 2 : w < 768 ? 2 : 4;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: cols, crossAxisSpacing: 16, mainAxisSpacing: 16, childAspectRatio: 0.72,
      ),
      itemCount: products.length,
      itemBuilder: (_, i) {
        final p = products[i];
        return ProductCard(name: p.name, imageUrl: p.imageUrl, price: p.price,
            originalPrice: p.originalPrice, badge: p.badge, primaryColor: primary, badgeColor: primary,
            onTap: () => onTap(p.id));
      },
    );
  }
}
