class ProductModel {
  final String id;
  final String name;
  final String imageUrl;
  final List<String> images;
  final double price;
  final double? originalPrice;
  final String? badge;
  final String category;
  final String description;
  final List<String> benefits;
  final String? usage;
  final double rating;
  final int reviewCount;
  final bool inStock;

  const ProductModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.images = const [],
    required this.price,
    this.originalPrice,
    this.badge,
    required this.category,
    required this.description,
    this.benefits = const [],
    this.usage,
    this.rating = 4.5,
    this.reviewCount = 0,
    this.inStock = true,
  });
}

class CategoryModel {
  final String id;
  final String name;
  final String imageUrl;
  final int productCount;

  const CategoryModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.productCount = 0,
  });
}
