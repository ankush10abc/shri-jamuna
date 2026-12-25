import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class ResinFooter extends StatelessWidget {
  const ResinFooter({super.key});

  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        color: AppColors.resinFooterBg,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('SHREE JAMUNA RESIN', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, letterSpacing: .6)),
            SizedBox(height: 10),
            Text('Industrial resin systems and application support for manufacturers.', style: TextStyle(color: Colors.white70, height: 1.5)),
            SizedBox(height: 18),
            Divider(color: Colors.white24),
            Text('© Shree Jamuna Resin', style: TextStyle(color: Colors.white60, fontSize: 12)),
          ],
        ),
      );
}
