import 'package:flutter/material.dart';
import '../layout/responsive_layout.dart';

class AppFooter extends StatelessWidget {
  final String brandName;
  final String tagline;
  final Color bgColor;
  final Color textColor;
  final List<_FooterSection> sections;

  const AppFooter({
    super.key,
    required this.brandName,
    required this.tagline,
    this.bgColor = const Color(0xFF1B2A1B),
    this.textColor = Colors.white,
    this.sections = const [],
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    return Container(
      color: bgColor,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 60,
        vertical: 48,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top section
          isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _BrandBlock(brandName: brandName, tagline: tagline, textColor: textColor),
                    const SizedBox(height: 32),
                    ...sections.map((s) => Padding(
                          padding: const EdgeInsets.only(bottom: 24),
                          child: _FooterSectionWidget(section: s, textColor: textColor),
                        )),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 2,
                      child: _BrandBlock(
                          brandName: brandName, tagline: tagline, textColor: textColor),
                    ),
                    ...sections.map((s) => Expanded(
                          child: _FooterSectionWidget(section: s, textColor: textColor),
                        )),
                  ],
                ),
          const SizedBox(height: 40),
          Divider(color: textColor.withOpacity(0.2)),
          const SizedBox(height: 16),
          Text(
            '© ${DateTime.now().year} $brandName. All rights reserved.',
            style: TextStyle(color: textColor.withOpacity(0.5), fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _BrandBlock extends StatelessWidget {
  final String brandName;
  final String tagline;
  final Color textColor;

  const _BrandBlock(
      {required this.brandName, required this.tagline, required this.textColor});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(brandName,
            style: TextStyle(
                color: textColor, fontSize: 22, fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),
        Text(tagline,
            style: TextStyle(color: textColor.withOpacity(0.6), fontSize: 13, height: 1.6)),
      ],
    );
  }
}

class _FooterSectionWidget extends StatelessWidget {
  final _FooterSection section;
  final Color textColor;

  const _FooterSectionWidget({required this.section, required this.textColor});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(section.title,
            style: TextStyle(
                color: textColor, fontSize: 14, fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        ...section.links.map((link) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: GestureDetector(
                onTap: link.onTap,
                child: Text(link.label,
                    style: TextStyle(
                        color: textColor.withOpacity(0.6), fontSize: 13)),
              ),
            )),
      ],
    );
  }
}

class _FooterSection {
  final String title;
  final List<_FooterLink> links;
  const _FooterSection({required this.title, required this.links});
}

class _FooterLink {
  final String label;
  final VoidCallback? onTap;
  const _FooterLink({required this.label, this.onTap});
}

// Factory helpers for easy construction
class FooterSection extends _FooterSection {
  const FooterSection({required super.title, required super.links});
}

class FooterLink extends _FooterLink {
  const FooterLink({required super.label, super.onTap});
}
