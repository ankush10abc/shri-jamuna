import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/layout/responsive_layout.dart';

class AdminHomePage extends StatelessWidget {
  const AdminHomePage({super.key});

  static const _stats = [
    (Icons.shopping_cart_outlined, 'Total Orders', '1,284', '+12%', Color(0xFF1565C0)),
    (Icons.attach_money, 'Revenue', '₹4,82,500', '+8%', Color(0xFF2E7D32)),
    (Icons.inventory_2_outlined, 'Products', '342', '+5', Color(0xFF6A1B9A)),
    (Icons.people_outline, 'Customers', '8,921', '+3%', Color(0xFFE65100)),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    return SingleChildScrollView(
      padding: EdgeInsets.all(isMobile ? 16 : 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Dashboard',
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text('Welcome back! Here\'s what\'s happening today.',
              style: TextStyle(color: Colors.grey[600], fontSize: 14)),
          const SizedBox(height: 24),
          // Stats grid
          GridView.count(
            crossAxisCount: isMobile ? 2 : 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: isMobile ? 1.4 : 1.6,
            children: _stats
                .map((s) => _StatCard(
                      icon: s.$1,
                      label: s.$2,
                      value: s.$3,
                      change: s.$4,
                      color: s.$5,
                    ))
                .toList(),
          ),
          const SizedBox(height: 28),
          // Recent orders placeholder
          _SectionCard(
            title: 'Recent Orders',
            child: _RecentOrdersTable(),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String change;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.change,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(change,
                    style: const TextStyle(
                        color: Color(0xFF2E7D32),
                        fontSize: 11,
                        fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value,
                  style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppColors.adminText)),
              Text(label,
                  style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500)),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final Widget child;

  const _SectionCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(title,
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w700)),
          ),
          const Divider(height: 1),
          child,
        ],
      ),
    );
  }
}

class _RecentOrdersTable extends StatelessWidget {
  static const _orders = [
    ('#ORD-1024', 'Rahul Sharma', 'Kumkumadi Face Oil', '₹899', 'Delivered'),
    ('#ORD-1023', 'Priya Patel', 'Brahmi Hair Oil', '₹549', 'Processing'),
    ('#ORD-1022', 'Amit Kumar', 'Ashwagandha Capsules', '₹449', 'Shipped'),
    ('#ORD-1021', 'Sneha Joshi', 'Rose Water Toner', '₹299', 'Pending'),
    ('#ORD-1020', 'Vikram Singh', 'Tulsi Green Tea', '₹349', 'Delivered'),
  ];

  static const _statusColors = {
    'Delivered': Color(0xFF2E7D32),
    'Processing': Color(0xFF1565C0),
    'Shipped': Color(0xFF6A1B9A),
    'Pending': Color(0xFFE65100),
  };

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: WidgetStateProperty.all(const Color(0xFFF5F7FA)),
        columns: const [
          DataColumn(label: Text('Order ID')),
          DataColumn(label: Text('Customer')),
          DataColumn(label: Text('Product')),
          DataColumn(label: Text('Amount')),
          DataColumn(label: Text('Status')),
        ],
        rows: _orders
            .map((o) => DataRow(cells: [
                  DataCell(Text(o.$1,
                      style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppColors.adminPrimary))),
                  DataCell(Text(o.$2)),
                  DataCell(Text(o.$3)),
                  DataCell(Text(o.$4,
                      style: const TextStyle(fontWeight: FontWeight.w600))),
                  DataCell(_StatusBadge(
                      status: o.$5,
                      color: _statusColors[o.$5] ?? Colors.grey)),
                ]))
            .toList(),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String status;
  final Color color;

  const _StatusBadge({required this.status, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(status,
          style: TextStyle(
              color: color, fontSize: 12, fontWeight: FontWeight.w600)),
    );
  }
}
