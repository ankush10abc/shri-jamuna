import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../layout/responsive_layout.dart';

/// Trust badges bar — inspired by AmritaNaturals/Kisalaya
class TrustBadgesBar extends StatelessWidget {
  const TrustBadgesBar({super.key});

  static const _badges = [
    (Icons.verified_outlined, '100% Natural'),
    (Icons.local_shipping_outlined, 'Free Shipping ₹500+'),
    (Icons.replay_outlined, 'Easy Returns'),
    (Icons.lock_outlined, 'Secure Payment'),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    return Container(
      color: const Color(0xFFF1F8E9),
      padding: EdgeInsets.symmetric(
          vertical: 20, horizontal: isMobile ? 16 : 40),
      child: isMobile
          ? GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 3,
              children: _badges.map(_buildBadge).toList(),
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: _badges.map(_buildBadge).toList(),
            ),
    );
  }

  Widget _buildBadge((IconData, String) badge) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(badge.$1, color: AppColors.customerPrimary, size: 22),
        const SizedBox(width: 8),
        Text(badge.$2,
            style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.customerText)),
      ],
    );
  }
}
