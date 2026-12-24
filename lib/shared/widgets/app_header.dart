import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../layout/responsive_layout.dart';

/// Reusable top announcement bar (like Kisalaya/AmritaNaturals)
class AnnouncementBar extends StatelessWidget {
  final String message;
  final Color bgColor;
  final Color textColor;

  const AnnouncementBar({
    super.key,
    required this.message,
    this.bgColor = AppColors.customerAnnouncementBg,
    this.textColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: bgColor,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: TextStyle(color: textColor, fontSize: 13, letterSpacing: 0.5),
      ),
    );
  }
}

/// Reusable app header with logo, nav links, and action icons
class AppHeader extends StatelessWidget {
  final String logoText;
  final List<(String, String)> navItems;
  final Color bgColor;
  final Color textColor;
  final Color primaryColor;
  final int cartCount;
  final VoidCallback? onCartTap;
  final void Function(String route)? onNavTap;

  const AppHeader({
    super.key,
    required this.logoText,
    required this.navItems,
    this.bgColor = AppColors.customerSurface,
    this.textColor = AppColors.customerText,
    this.primaryColor = AppColors.customerPrimary,
    this.cartCount = 0,
    this.onCartTap,
    this.onNavTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: bgColor,
      child: ContentWrapper(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: SizedBox(
          height: 70,
          child: Row(
            children: [
              // Logo
              Text(
                logoText,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: primaryColor,
                  letterSpacing: 1,
                ),
              ),
              const Spacer(),
              // Nav links (desktop only)
              if (!ResponsiveLayout.isMobile(context))
                Row(
                  children: navItems
                      .map((item) => _NavLink(
                            label: item.$1,
                            onTap: () => onNavTap?.call(item.$2),
                            textColor: textColor,
                            primaryColor: primaryColor,
                          ))
                      .toList(),
                ),
              const SizedBox(width: 16),
              // Cart icon
              Stack(
                clipBehavior: Clip.none,
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_bag_outlined),
                    color: textColor,
                    onPressed: onCartTap,
                  ),
                  if (cartCount > 0)
                    Positioned(
                      right: 4,
                      top: 4,
                      child: Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          color: primaryColor,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '$cartCount',
                          style: const TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                    ),
                ],
              ),
              // Mobile menu
              if (ResponsiveLayout.isMobile(context))
                IconButton(
                  icon: const Icon(Icons.menu),
                  color: textColor,
                  onPressed: () => _showMobileMenu(context),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _showMobileMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) => Column(
        mainAxisSize: MainAxisSize.min,
        children: navItems
            .map((item) => ListTile(
                  title: Text(item.$1),
                  onTap: () {
                    Navigator.pop(context);
                    onNavTap?.call(item.$2);
                  },
                ))
            .toList(),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final Color textColor;
  final Color primaryColor;

  const _NavLink({
    required this.label,
    required this.onTap,
    required this.textColor,
    required this.primaryColor,
  });

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: _hovered ? widget.primaryColor : widget.textColor,
                ),
              ),
              const SizedBox(height: 2),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 2,
                width: _hovered ? 20 : 0,
                color: widget.primaryColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
