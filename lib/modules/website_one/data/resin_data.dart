import 'package:flutter/material.dart';
import '../../../shared/models/product_model.dart';

class ResinData {
  ResinData._();

  static const categories = [
    CategoryModel(id: 'epoxy',      name: 'Epoxy Resins',        imageUrl: 'https://images.unsplash.com/photo-1581092918056-0c4c3acd3789?w=600', productCount: 12),
    CategoryModel(id: 'polyester',  name: 'Polyester Resins',    imageUrl: 'https://images.unsplash.com/photo-1565193566173-7a0ee3dbe261?w=600', productCount: 9),
    CategoryModel(id: 'alkyd',      name: 'Alkyd Resins',        imageUrl: 'https://images.unsplash.com/photo-1518770660439-4636190af475?w=600', productCount: 7),
    CategoryModel(id: 'phenolic',   name: 'Phenolic Resins',     imageUrl: 'https://images.unsplash.com/photo-1532187863486-abf9dbad1b69?w=600', productCount: 6),
    CategoryModel(id: 'acrylic',    name: 'Acrylic Resins',      imageUrl: 'https://images.unsplash.com/photo-1581092160607-ee22621dd758?w=600', productCount: 8),
    CategoryModel(id: 'polyurethane', name: 'Polyurethane Resins', imageUrl: 'https://images.unsplash.com/photo-1565193566173-7a0ee3dbe261?w=600', productCount: 5),
    CategoryModel(id: 'polyamide',    name: 'Polyamide Resins',    imageUrl: 'https://images.unsplash.com/photo-1532187863486-abf9dbad1b69?w=600', productCount: 4),
  ];

  static const products = [
    ProductModel(
      id: 'sjr-ep-01', name: 'SJR Epoxy Resin EP-100', category: 'epoxy',
      imageUrl: 'https://images.unsplash.com/photo-1581092918056-0c4c3acd3789?w=600',
      images: ['https://images.unsplash.com/photo-1581092918056-0c4c3acd3789?w=600'],
      price: 0, badge: 'Bestseller', rating: 4.9, reviewCount: 142,
      description: 'General purpose bisphenol-A based liquid epoxy resin with excellent mechanical strength, chemical resistance and electrical insulation properties. Widely used in coatings, adhesives, composites and electrical laminates.',
      benefits: ['High mechanical strength', 'Excellent chemical resistance', 'Superior adhesion', 'Low viscosity for easy processing', 'Versatile curing options'],
      usage: 'Mix with suitable hardener at recommended ratio. Pot life: 30–45 min at 25°C. Full cure: 24 hrs at RT or 2 hrs at 80°C.',
    ),
    ProductModel(
      id: 'sjr-ep-02', name: 'SJR Epoxy Resin EP-200 (Low Viscosity)', category: 'epoxy',
      imageUrl: 'https://images.unsplash.com/photo-1581092918056-0c4c3acd3789?w=600',
      images: ['https://images.unsplash.com/photo-1581092918056-0c4c3acd3789?w=600'],
      price: 0, badge: 'New', rating: 4.8, reviewCount: 67,
      description: 'Ultra-low viscosity epoxy resin ideal for vacuum infusion, filament winding and resin transfer moulding (RTM). Excellent wet-out of reinforcements with minimal void content.',
      benefits: ['Ultra-low viscosity', 'Ideal for RTM & infusion', 'Minimal void content', 'Excellent fibre wet-out', 'High Tg after cure'],
      usage: 'Process at 20–30°C. Mix ratio: 100:30 by weight with SJR Hardener H-20. Infusion pot life: 60–90 min.',
    ),
    ProductModel(
      id: 'sjr-ep-03', name: 'SJR Epoxy Novolac EN-300', category: 'epoxy',
      imageUrl: 'https://images.unsplash.com/photo-1581092918056-0c4c3acd3789?w=600',
      images: ['https://images.unsplash.com/photo-1581092918056-0c4c3acd3789?w=600'],
      price: 0, badge: 'Premium', rating: 4.7, reviewCount: 89,
      description: 'Epoxy novolac resin with high functionality for elevated temperature and chemical resistance applications. Suitable for chemical plant linings, FRP pipes and high-performance coatings.',
      benefits: ['High temperature resistance (up to 200°C)', 'Excellent chemical resistance', 'High crosslink density', 'Suitable for FRP pipes', 'Chemical plant linings'],
      usage: 'Use with amine or anhydride hardeners. Recommended cure: 80°C/2hr + 150°C/2hr post-cure.',
    ),
    ProductModel(
      id: 'sjr-pe-01', name: 'SJR Orthophthalic Polyester OP-100', category: 'polyester',
      imageUrl: 'https://images.unsplash.com/photo-1565193566173-7a0ee3dbe261?w=600',
      images: ['https://images.unsplash.com/photo-1565193566173-7a0ee3dbe261?w=600'],
      price: 0, rating: 4.6, reviewCount: 203,
      description: 'General purpose orthophthalic unsaturated polyester resin pre-accelerated for room temperature cure. Suitable for hand lay-up, spray-up and filament winding of FRP products.',
      benefits: ['Pre-accelerated', 'Room temperature cure', 'Good mechanical properties', 'Cost-effective', 'Wide application range'],
      usage: 'Add 1–2% MEKP catalyst. Gel time: 15–25 min at 25°C. Demould after 60–90 min.',
    ),
    ProductModel(
      id: 'sjr-pe-02', name: 'SJR Isophthalic Polyester IP-200', category: 'polyester',
      imageUrl: 'https://images.unsplash.com/photo-1565193566173-7a0ee3dbe261?w=600',
      images: ['https://images.unsplash.com/photo-1565193566173-7a0ee3dbe261?w=600'],
      price: 0, badge: 'Popular', rating: 4.8, reviewCount: 156,
      description: 'Premium isophthalic polyester resin offering superior water resistance, hydrolytic stability and mechanical properties over orthophthalic grades. Ideal for marine, chemical storage and water treatment applications.',
      benefits: ['Superior water resistance', 'Hydrolytic stability', 'Marine grade quality', 'Chemical storage tanks', 'Better mechanical properties'],
      usage: 'Add 1–1.5% MEKP. Gel time: 20–30 min at 25°C. Post-cure at 60°C for 2 hrs recommended.',
    ),
    ProductModel(
      id: 'sjr-al-01', name: 'SJR Long Oil Alkyd AL-100', category: 'alkyd',
      imageUrl: 'https://images.unsplash.com/photo-1518770660439-4636190af475?w=600',
      images: ['https://images.unsplash.com/photo-1518770660439-4636190af475?w=600'],
      price: 0, rating: 4.5, reviewCount: 118,
      description: 'Long oil alkyd resin based on linseed/soya oil for air-drying decorative and protective coatings. Excellent gloss, flexibility and outdoor durability. Used in architectural and industrial paints.',
      benefits: ['Air-drying', 'Excellent gloss retention', 'Good flexibility', 'Outdoor durability', 'Compatible with driers'],
      usage: 'Thin with mineral spirits to working viscosity. Add cobalt/manganese driers at 0.05–0.1% on resin solids.',
    ),
    ProductModel(
      id: 'sjr-al-02', name: 'SJR Medium Oil Alkyd AL-200', category: 'alkyd',
      imageUrl: 'https://images.unsplash.com/photo-1518770660439-4636190af475?w=600',
      images: ['https://images.unsplash.com/photo-1518770660439-4636190af475?w=600'],
      price: 0, badge: 'New', rating: 4.6, reviewCount: 74,
      description: 'Medium oil alkyd resin for industrial maintenance coatings, primers and enamels. Balanced drying speed with good hardness development and chemical resistance.',
      benefits: ['Balanced drying speed', 'Good hardness', 'Industrial maintenance', 'Primer & enamel use', 'Chemical resistance'],
      usage: 'Formulate with pigments, driers and solvents. Dry to touch: 2–4 hrs. Hard dry: 16–24 hrs.',
    ),
    ProductModel(
      id: 'sjr-ph-01', name: 'SJR Resole Phenolic PH-100', category: 'phenolic',
      imageUrl: 'https://images.unsplash.com/photo-1532187863486-abf9dbad1b69?w=600',
      images: ['https://images.unsplash.com/photo-1532187863486-abf9dbad1b69?w=600'],
      price: 0, rating: 4.7, reviewCount: 92,
      description: 'Resole type phenolic resin for high-temperature resistant coatings, laminates and foundry applications. Excellent heat resistance up to 250°C, chemical resistance and dimensional stability.',
      benefits: ['Heat resistance up to 250°C', 'Foundry applications', 'Excellent dimensional stability', 'Chemical resistance', 'Electrical insulation'],
      usage: 'Cure with acid catalyst or heat. Baking cure: 150–180°C for 20–30 min. Acid cure: add 5–10% p-TSA.',
    ),
    ProductModel(
      id: 'sjr-ac-01', name: 'SJR Acrylic Resin AC-100', category: 'acrylic',
      imageUrl: 'https://images.unsplash.com/photo-1581092160607-ee22621dd758?w=600',
      images: ['https://images.unsplash.com/photo-1581092160607-ee22621dd758?w=600'],
      price: 0, badge: 'Popular', rating: 4.8, reviewCount: 134,
      description: 'Thermoplastic acrylic resin solution for high-gloss, UV-resistant coatings and inks. Excellent clarity, colour retention and weathering resistance. Suitable for automotive refinish and industrial topcoats.',
      benefits: ['UV resistant', 'High gloss', 'Excellent clarity', 'Colour retention', 'Automotive grade'],
      usage: 'Dilute to application viscosity with ketone/ester solvents. Apply by spray. Force dry at 60°C/30 min.',
    ),
    ProductModel(
      id: 'sjr-pa-01', name: 'SJR Polyamide Resin PA-100', category: 'polyamide',
      imageUrl: 'https://images.unsplash.com/photo-1532187863486-abf9dbad1b69?w=600',
      images: ['https://images.unsplash.com/photo-1532187863486-abf9dbad1b69?w=600'],
      price: 0, badge: 'New', rating: 4.8, reviewCount: 56,
      description: 'Dimer acid-based polyamide resin for use as epoxy curing agent and in printing inks, adhesives and coatings. Provides excellent flexibility, adhesion and chemical resistance to cured epoxy systems.',
      benefits: ['Epoxy curing agent', 'Excellent flexibility', 'Superior adhesion', 'Chemical resistance', 'Printing inks & adhesives'],
      usage: 'Use at 40–60 phr with standard epoxy resins. Mix thoroughly at room temperature. Pot life: 60–90 min at 25°C.',
    ),
    ProductModel(
      id: 'sjr-pa-02', name: 'SJR Polyamide Resin PA-200 (High Amine)', category: 'polyamide',
      imageUrl: 'https://images.unsplash.com/photo-1532187863486-abf9dbad1b69?w=600',
      images: ['https://images.unsplash.com/photo-1532187863486-abf9dbad1b69?w=600'],
      price: 0, badge: 'Popular', rating: 4.7, reviewCount: 43,
      description: 'High amine value polyamide resin offering faster cure and improved hardness. Ideal for high-build epoxy coatings, floor coatings and marine primers requiring rapid return to service.',
      benefits: ['High amine value', 'Faster cure speed', 'High-build coatings', 'Marine primers', 'Floor coating grade'],
      usage: 'Mix ratio: 1:1 by weight with standard liquid epoxy. Pot life: 30–45 min. Overcoat time: 6–8 hrs at 25°C.',
    ),
    ProductModel(
      id: 'sjr-pa-03', name: 'SJR Polyamide Resin PA-300 (Ink Grade)', category: 'polyamide',
      imageUrl: 'https://images.unsplash.com/photo-1532187863486-abf9dbad1b69?w=600',
      images: ['https://images.unsplash.com/photo-1532187863486-abf9dbad1b69?w=600'],
      price: 0, rating: 4.6, reviewCount: 38,
      description: 'Solvent-soluble polyamide resin specifically formulated for gravure and flexographic printing inks. Provides excellent pigment wetting, gloss, adhesion to films and heat resistance.',
      benefits: ['Gravure & flexo inks', 'Excellent pigment wetting', 'High gloss', 'Film adhesion', 'Heat resistance'],
      usage: 'Dissolve in alcohols, esters or aromatic solvents at 40–50% solids. Grind with pigments using standard ink mill.',
    ),
    ProductModel(
      id: 'sjr-pu-01', name: 'SJR Polyurethane Resin PU-100', category: 'polyurethane',
      imageUrl: 'https://images.unsplash.com/photo-1565193566173-7a0ee3dbe261?w=600',
      images: ['https://images.unsplash.com/photo-1565193566173-7a0ee3dbe261?w=600'],
      price: 0, rating: 4.7, reviewCount: 88,
      description: 'Two-component polyurethane resin system for flexible and rigid foam, elastomers and coatings. Excellent abrasion resistance, flexibility and chemical resistance across a wide temperature range.',
      benefits: ['Two-component system', 'Flexible & rigid grades', 'Excellent abrasion resistance', 'Wide temperature range', 'Chemical resistance'],
      usage: 'Mix Part A (polyol) and Part B (isocyanate) at specified ratio. Pot life: 10–20 min. Demould: 30–60 min.',
    ),
  ];

  static const industries = [
    _Industry('Paints & Coatings',    Icons.format_paint_outlined,    'Alkyd, acrylic and epoxy resins for decorative and industrial coatings'),
    _Industry('Construction',         Icons.apartment_outlined,        'Epoxy and polyester resins for flooring, waterproofing and structural repair'),
    _Industry('Composites & FRP',     Icons.layers_outlined,           'Polyester and epoxy resins for FRP pipes, tanks, panels and structural composites'),
    _Industry('Electrical & Electronics', Icons.electrical_services_outlined, 'Epoxy and phenolic resins for laminates, encapsulation and insulation'),
    _Industry('Marine',               Icons.directions_boat_outlined,  'Isophthalic polyester and epoxy resins for boat hulls and marine structures'),
    _Industry('Automotive',           Icons.directions_car_outlined,   'Acrylic and polyurethane resins for automotive refinish and OEM coatings'),
    _Industry('Chemical Processing',  Icons.science_outlined,          'Epoxy novolac and vinyl ester resins for chemical-resistant linings and tanks'),
    _Industry('Foundry',              Icons.factory_outlined,          'Phenolic and furan resins for sand binders and shell moulding'),
  ];
}

class _Industry {
  final String name;
  final dynamic icon;
  final String description;
  const _Industry(this.name, this.icon, this.description);
}
