import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class CategoryItem {
  final String name;
  final String imageUrl;
  final VoidCallback? onTap;
  const CategoryItem({required this.name, required this.imageUrl, this.onTap});
}

class CategoryGrid extends StatelessWidget {
  final List<CategoryItem> categories;
  final String? sectionTitle;
  final Color accentColor;

  const CategoryGrid({
    super.key,
    required this.categories,
    this.sectionTitle,
    this.accentColor = AppColors.herbPrimary,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final crossAxisCount = width < 480 ? 2 : width < 768 ? 3 : 4;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (sectionTitle != null) ...[
          SectionHeader(title: sectionTitle!, accentColor: accentColor),
          const SizedBox(height: 24),
        ],
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.85,
          ),
          itemCount: categories.length,
          itemBuilder: (_, i) => _CategoryCard(item: categories[i]),
        ),
      ],
    );
  }
}

class _CategoryCard extends StatefulWidget {
  final CategoryItem item;
  const _CategoryCard({required this.item});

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
        onTap: widget.item.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: Matrix4.identity()..scale(_hovered ? 1.03 : 1.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: _hovered ? 0.15 : 0.07),
                blurRadius: _hovered ? 20 : 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  widget.item.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: const Color(0xFFE8F5E9),
                    child: const Icon(Icons.eco, size: 40, color: AppColors.herbPrimaryLight),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.transparent, Colors.black.withValues(alpha: 0.6)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 12, left: 12, right: 12,
                  child: Text(widget.item.name,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final String? viewAllLabel;
  final VoidCallback? onViewAll;
  final Color accentColor;

  const SectionHeader({
    super.key,
    required this.title,
    this.viewAllLabel,
    this.onViewAll,
    this.accentColor = AppColors.herbPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 6),
            Container(width: 48, height: 3, color: accentColor),
          ],
        ),
        if (viewAllLabel != null)
          TextButton(
            onPressed: onViewAll,
            child: Text(viewAllLabel!, style: TextStyle(color: accentColor, fontWeight: FontWeight.w600)),
          ),
      ],
    );
  }
}
