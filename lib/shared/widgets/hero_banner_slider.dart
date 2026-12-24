import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../../core/theme/app_colors.dart';

class BannerSlide {
  final String imageUrl;
  final String headline;
  final String subheadline;
  final String ctaLabel;
  final Color ctaColor;
  final VoidCallback? onCtaTap;

  const BannerSlide({
    required this.imageUrl,
    required this.headline,
    required this.subheadline,
    required this.ctaLabel,
    this.ctaColor = AppColors.herbPrimary,
    this.onCtaTap,
  });
}

class HeroBannerSlider extends StatefulWidget {
  final List<BannerSlide> slides;
  final double height;

  const HeroBannerSlider({super.key, required this.slides, this.height = 520});

  @override
  State<HeroBannerSlider> createState() => _HeroBannerSliderState();
}

class _HeroBannerSliderState extends State<HeroBannerSlider> {
  int _current = 0;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width < 768;
    return Stack(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            height: isMobile ? 320 : widget.height,
            viewportFraction: 1.0,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 5),
            autoPlayCurve: Curves.easeInOut,
            onPageChanged: (i, _) => setState(() => _current = i),
          ),
          items: widget.slides.map((s) => _SlideWidget(slide: s)).toList(),
        ),
        Positioned(
          bottom: 16, left: 0, right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: widget.slides.asMap().entries.map((e) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: _current == e.key ? 24 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: _current == e.key ? Colors.white : Colors.white.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(4),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _SlideWidget extends StatelessWidget {
  final BannerSlide slide;
  const _SlideWidget({required this.slide});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width < 768;
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.network(
          slide.imageUrl,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [slide.ctaColor.withValues(alpha: 0.8), slide.ctaColor],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.black.withValues(alpha: 0.6), Colors.transparent],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 80, vertical: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(slide.headline,
                  style: TextStyle(color: Colors.white, fontSize: isMobile ? 28 : 48, fontWeight: FontWeight.w700, height: 1.2)),
              const SizedBox(height: 12),
              Text(slide.subheadline,
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: isMobile ? 14 : 18)),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: slide.onCtaTap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: slide.ctaColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                ),
                child: Text(slide.ctaLabel, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
