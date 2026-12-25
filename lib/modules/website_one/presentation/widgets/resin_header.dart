import 'package:flutter/material.dart';
import '../../../../core/config/app_constants.dart';
import '../../../../core/theme/app_colors.dart';

class ResinHeader extends StatelessWidget {
  final ValueChanged<String> onNavTap;
  const ResinHeader({super.key, required this.onNavTap});

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 760;
    return Material(
      color: Colors.white,
      elevation: 2,
      child: SizedBox(
        height: 70,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: compact ? 16 : 48),
          child: Row(
            children: [
              InkWell(
                onTap: () => onNavTap('/shree_jamuna_resin'),
                child: const Text('SHREE JAMUNA RESIN', style: TextStyle(color: AppColors.resinPrimary, fontSize: 17, fontWeight: FontWeight.w800, letterSpacing: .5)),
              ),
              const Spacer(),
              if (compact)
                PopupMenuButton<String>(
                  icon: const Icon(Icons.menu, color: AppColors.resinPrimary),
                  onSelected: onNavTap,
                  itemBuilder: (_) => AppConstants.resinNavItems.map((item) => PopupMenuItem(value: item.$2, child: Text(item.$1))).toList(),
                )
              else
                ...AppConstants.resinNavItems.map((item) => TextButton(onPressed: () => onNavTap(item.$2), child: Text(item.$1, style: const TextStyle(color: AppColors.resinText, fontWeight: FontWeight.w600)))),
            ],
          ),
        ),
      ),
    );
  }
}
