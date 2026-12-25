import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/layout/responsive_layout.dart';

class AdminDashboardPage extends StatefulWidget {
  final Widget child;
  const AdminDashboardPage({super.key, required this.child});

  @override
  State<AdminDashboardPage> createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends State<AdminDashboardPage> {
  int _selectedIndex = 0;

  static const _navItems = [
    (Icons.dashboard_outlined, 'Dashboard', '/shree_jamuna_resin/admin'),
    (Icons.inventory_2_outlined, 'Products', '/shree_jamuna_resin/admin/products'),
    (Icons.category_outlined, 'Categories', '/shree_jamuna_resin/admin/categories'),
    (Icons.shopping_cart_outlined, 'Orders', '/shree_jamuna_resin/admin/orders'),
    (Icons.people_outline, 'Customers', '/shree_jamuna_resin/admin/customers'),
    (Icons.bar_chart_outlined, 'Analytics', '/shree_jamuna_resin/admin/analytics'),
    (Icons.settings_outlined, 'Settings', '/shree_jamuna_resin/admin/settings'),
  ];

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveLayout.isDesktop(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.adminSurface,
        elevation: 0,
        leading: isDesktop
            ? null
            : IconButton(
                icon: const Icon(Icons.menu),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
        title: const Text('Shree Jamuna Resin Admin',
            style: TextStyle(
                fontWeight: FontWeight.w700, color: AppColors.adminPrimary)),
        actions: [
          IconButton(
              icon: const Icon(Icons.notifications_outlined), onPressed: () {}),
          const CircleAvatar(
            radius: 16,
            backgroundColor: AppColors.adminPrimary,
            child: Text('A',
                style: TextStyle(color: Colors.white, fontSize: 13)),
          ),
          const SizedBox(width: 16),
        ],
      ),
      drawer: isDesktop ? null : _buildDrawer(),
      body: Row(
        children: [
          if (isDesktop) _buildSidebar(),
          Expanded(child: widget.child),
        ],
      ),
    );
  }

  Widget _buildSidebar() {
    return Container(
      width: 220,
      color: AppColors.adminSidebar,
      child: Column(
        children: [
          const SizedBox(height: 16),
          ..._navItems.asMap().entries.map((e) => _SidebarItem(
                icon: e.value.$1,
                label: e.value.$2,
                selected: _selectedIndex == e.key,
                onTap: () => setState(() => _selectedIndex = e.key),
              )),
        ],
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: AppColors.adminSidebar,
      child: Column(
        children: [
          const SizedBox(height: 48),
          ..._navItems.asMap().entries.map((e) => _SidebarItem(
                icon: e.value.$1,
                label: e.value.$2,
                selected: _selectedIndex == e.key,
                onTap: () {
                  setState(() => _selectedIndex = e.key);
                  Navigator.pop(context);
                },
              )),
        ],
      ),
    );
  }
}

class _SidebarItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _SidebarItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  State<_SidebarItem> createState() => _SidebarItemState();
}

class _SidebarItemState extends State<_SidebarItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final active = widget.selected || _hovered;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: active
                ? AppColors.adminPrimary.withOpacity(0.2)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: widget.selected
                ? Border(
                    left: BorderSide(
                        color: AppColors.adminAccent, width: 3))
                : null,
          ),
          child: Row(
            children: [
              Icon(widget.icon,
                  size: 20,
                  color: active
                      ? AppColors.adminAccent
                      : AppColors.adminSidebarText),
              const SizedBox(width: 12),
              Text(widget.label,
                  style: TextStyle(
                      fontSize: 13,
                      fontWeight: widget.selected
                          ? FontWeight.w600
                          : FontWeight.w400,
                      color: active
                          ? Colors.white
                          : AppColors.adminSidebarText)),
            ],
          ),
        ),
      ),
    );
  }
}
