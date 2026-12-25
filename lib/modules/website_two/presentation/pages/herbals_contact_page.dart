import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../shared/widgets/app_header.dart';
import '../../../../shared/widgets/app_footer.dart';
import '../../../../shared/layout/responsive_layout.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/config/app_constants.dart';

class HerbalsContactPage extends StatefulWidget {
  const HerbalsContactPage({super.key});

  @override
  State<HerbalsContactPage> createState() => _HerbalsContactPageState();
}

class _HerbalsContactPageState extends State<HerbalsContactPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _subjectCtrl = TextEditingController();
  final _msgCtrl = TextEditingController();
  bool _submitted = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _subjectCtrl.dispose();
    _msgCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      setState(() => _submitted = true);
    }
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
              AppHeader(
                logoText: 'Shri Jamuna',
                navItems: AppConstants.herbalsNavItems,
                primaryColor: AppColors.herbPrimary,
                onNavTap: (r) => context.go(r),
              ),
              const Divider(height: 1, color: AppColors.herbDivider),
            ]),
          ),
          SliverToBoxAdapter(
            child: Column(
              children: [
                // Page hero
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 60, vertical: 48),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF1B5E20), Color(0xFF2E7D32)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      GestureDetector(
                        onTap: () => context.go('/shree_jamuna_herbals'),
                        child: const Text('Home', style: TextStyle(color: Colors.white70, fontSize: 13)),
                      ),
                      const Text(' / ', style: TextStyle(color: Colors.white38, fontSize: 13)),
                      const Text('Contact', style: TextStyle(color: Colors.white, fontSize: 13)),
                    ]),
                    const SizedBox(height: 16),
                    const Text('Get in Touch',
                        style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    const Text('We\'d love to hear from you. Our team is always here to help.',
                        style: TextStyle(color: Colors.white70, fontSize: 15)),
                  ]),
                ),

                // Contact info cards
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 60, vertical: 40),
                  child: isMobile
                      ? Column(children: _contactCards.map((c) => Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: _ContactInfoCard(icon: c.$1, title: c.$2, lines: c.$3),
                          )).toList())
                      : Row(children: _contactCards.map((c) => Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              child: _ContactInfoCard(icon: c.$1, title: c.$2, lines: c.$3),
                            ),
                          )).toList()),
                ),

                // Form + Map
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 60),
                  child: isMobile
                      ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          _ContactForm(
                            formKey: _formKey,
                            nameCtrl: _nameCtrl,
                            emailCtrl: _emailCtrl,
                            phoneCtrl: _phoneCtrl,
                            subjectCtrl: _subjectCtrl,
                            msgCtrl: _msgCtrl,
                            submitted: _submitted,
                            onSubmit: _submit,
                          ),
                          const SizedBox(height: 32),
                          _MapPlaceholder(),
                        ])
                      : Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Expanded(flex: 3, child: _ContactForm(
                            formKey: _formKey,
                            nameCtrl: _nameCtrl,
                            emailCtrl: _emailCtrl,
                            phoneCtrl: _phoneCtrl,
                            subjectCtrl: _subjectCtrl,
                            msgCtrl: _msgCtrl,
                            submitted: _submitted,
                            onSubmit: _submit,
                          )),
                          const SizedBox(width: 32),
                          Expanded(flex: 2, child: _MapPlaceholder()),
                        ]),
                ),

                const SizedBox(height: 60),

                // FAQ
                Container(
                  color: AppColors.herbCategoryBg,
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 80, vertical: 56),
                  child: Column(children: [
                    Text('Frequently Asked Questions',
                        style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center),
                    const SizedBox(height: 6),
                    Center(child: Container(width: 48, height: 3, color: AppColors.herbPrimary)),
                    const SizedBox(height: 32),
                    const _FaqList(),
                  ]),
                ),

                AppFooter(
                  brandName: 'Shri Jamuna',
                  tagline: 'Pure Ayurvedic products for holistic wellness.',
                  bgColor: AppColors.herbFooterBg,
                  sections: [
                    FooterSection(title: 'Quick Links', links: [
                      FooterLink(label: 'Home', onTap: () => context.go('/shree_jamuna_herbals')),
                      FooterLink(label: 'Products', onTap: () => context.go('/shree_jamuna_herbals/products')),
                      FooterLink(label: 'About Us', onTap: () => context.go('/shree_jamuna_herbals/about')),
                      FooterLink(label: 'Blog', onTap: () => context.go('/shree_jamuna_herbals/blog')),
                    ]),
                    FooterSection(title: 'Contact', links: [
                      FooterLink(label: 'info@shrijamuna.com'),
                      FooterLink(label: '+91 70003 04456'),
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

  static const _contactCards = [
    (Icons.location_on_outlined, 'Our Address', ['123, Herbal Lane, Green Park,', 'New Delhi – 110016, India']),
    (Icons.phone_outlined, 'Phone', ['+91 70003 04456', '+91 70003 04456', 'Mon–Sat: 9am–6pm']),
    (Icons.email_outlined, 'Email', ['info@shrijamuna.com', 'support@shrijamuna.com']),
    (Icons.access_time_outlined, 'Working Hours', ['Monday – Saturday', '9:00 AM – 6:00 PM', 'Sunday: Closed']),
  ];
}

class _ContactInfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final List<String> lines;
  const _ContactInfoCard({required this.icon, required this.title, required this.lines});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 10)],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: AppColors.herbCategoryBg, borderRadius: BorderRadius.circular(8)),
          child: Icon(icon, color: AppColors.herbPrimary, size: 22),
        ),
        const SizedBox(height: 14),
        Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.herbText)),
        const SizedBox(height: 8),
        ...lines.map((l) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(l, style: const TextStyle(fontSize: 13, color: AppColors.herbTextLight, height: 1.5)),
            )),
      ]),
    );
  }
}

class _ContactForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController nameCtrl, emailCtrl, phoneCtrl, subjectCtrl, msgCtrl;
  final bool submitted;
  final VoidCallback onSubmit;

  const _ContactForm({
    required this.formKey,
    required this.nameCtrl,
    required this.emailCtrl,
    required this.phoneCtrl,
    required this.subjectCtrl,
    required this.msgCtrl,
    required this.submitted,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    if (submitted) {
      return Container(
        padding: const EdgeInsets.all(40),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 12)],
        ),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.check_circle_outline, color: AppColors.herbPrimary, size: 64),
          const SizedBox(height: 16),
          const Text('Message Sent!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.herbText)),
          const SizedBox(height: 8),
          const Text('Thank you for reaching out. We\'ll get back to you within 24 hours.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: AppColors.herbTextLight, height: 1.6)),
        ]),
      );
    }

    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 12)],
      ),
      child: Form(
        key: formKey,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Send us a Message',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.herbText)),
          const SizedBox(height: 4),
          Container(width: 40, height: 3, color: AppColors.herbPrimary),
          const SizedBox(height: 24),
          Row(children: [
            Expanded(child: _Field(ctrl: nameCtrl, label: 'Full Name', hint: 'Your name', validator: (v) => v!.isEmpty ? 'Required' : null)),
            const SizedBox(width: 16),
            Expanded(child: _Field(ctrl: phoneCtrl, label: 'Phone', hint: '+91 XXXXX XXXXX')),
          ]),
          const SizedBox(height: 16),
          _Field(ctrl: emailCtrl, label: 'Email Address', hint: 'your@email.com',
              validator: (v) => v!.isEmpty ? 'Required' : (!v.contains('@') ? 'Invalid email' : null)),
          const SizedBox(height: 16),
          _Field(ctrl: subjectCtrl, label: 'Subject', hint: 'How can we help you?'),
          const SizedBox(height: 16),
          _Field(ctrl: msgCtrl, label: 'Message', hint: 'Write your message here...', maxLines: 5,
              validator: (v) => v!.isEmpty ? 'Required' : null),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onSubmit,
              icon: const Icon(Icons.send_outlined, size: 18),
              label: const Text('Send Message', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.herbPrimary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final TextEditingController ctrl;
  final String label;
  final String hint;
  final int maxLines;
  final String? Function(String?)? validator;

  const _Field({
    required this.ctrl,
    required this.label,
    required this.hint,
    this.maxLines = 1,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.herbText)),
      const SizedBox(height: 6),
      TextFormField(
        controller: ctrl,
        maxLines: maxLines,
        validator: validator,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: AppColors.herbTextLight, fontSize: 13),
          filled: true,
          fillColor: AppColors.herbBg,
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.herbDivider)),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.herbDivider)),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.herbPrimary, width: 1.5)),
        ),
      ),
    ]);
  }
}

class _MapPlaceholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Find Us', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.herbText)),
      const SizedBox(height: 4),
      Container(width: 40, height: 3, color: AppColors.herbPrimary),
      const SizedBox(height: 20),
      Container(
        height: 300,
        decoration: BoxDecoration(
          color: AppColors.herbCategoryBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.herbDivider),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              Image.network(
                'https://images.unsplash.com/photo-1524661135-423995f22d0b?w=800',
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
                errorBuilder: (_, __, ___) => Container(color: AppColors.herbCategoryBg),
              ),
              Container(color: Colors.black.withValues(alpha: 0.3)),
              const Center(
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Icon(Icons.location_on, color: Colors.red, size: 48),
                  SizedBox(height: 8),
                  Text('Shri Jamuna Herbals',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
                  Text('123, Herbal Lane, New Delhi',
                      style: TextStyle(color: Colors.white70, fontSize: 13)),
                ]),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 20),
      // Social links
      const Text('Follow Us', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.herbText)),
      const SizedBox(height: 12),
      Row(children: [
        _SocialBtn(icon: Icons.facebook, label: 'Facebook'),
        const SizedBox(width: 12),
        _SocialBtn(icon: Icons.camera_alt_outlined, label: 'Instagram'),
        const SizedBox(width: 12),
        _SocialBtn(icon: Icons.play_circle_outline, label: 'YouTube'),
      ]),
    ]);
  }
}

class _SocialBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  const _SocialBtn({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.herbDivider),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 16, color: AppColors.herbPrimary),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.herbText)),
      ]),
    );
  }
}

class _FaqList extends StatefulWidget {
  const _FaqList();

  @override
  State<_FaqList> createState() => _FaqListState();
}

class _FaqListState extends State<_FaqList> {
  int? _expanded;

  static const _faqs = [
    ('How long does delivery take?', 'We deliver pan India within 3–5 business days. Express delivery (1–2 days) is available for select pin codes.'),
    ('Are your products 100% natural?', 'Yes, all Shri Jamuna products are made from 100% natural and organic ingredients with no artificial colors, fragrances or preservatives.'),
    ('What is your return policy?', 'We offer a 7-day hassle-free return policy. If you\'re not satisfied, contact us and we\'ll arrange a pickup and full refund.'),
    ('Do you offer bulk or wholesale orders?', 'Yes! We offer special pricing for bulk orders above ₹10,000. Please email us at wholesale@shrijamuna.com for details.'),
    ('Are your products safe for children?', 'Most of our products are suitable for adults. Products safe for children are clearly labeled. Always consult a physician for children under 12.'),
    ('How can I track my order?', 'Once your order is shipped, you\'ll receive an SMS and email with the tracking number. You can also track via our website.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: _faqs.asMap().entries.map((e) => Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 6)],
        ),
        child: ExpansionTile(
          initiallyExpanded: _expanded == e.key,
          onExpansionChanged: (v) => setState(() => _expanded = v ? e.key : null),
          tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
          childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          title: Text(e.value.$1,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.herbText)),
          iconColor: AppColors.herbPrimary,
          collapsedIconColor: AppColors.herbTextLight,
          children: [
            Text(e.value.$2,
                style: const TextStyle(fontSize: 13, color: AppColors.herbTextLight, height: 1.6)),
          ],
        ),
      )).toList(),
    );
  }
}
