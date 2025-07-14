class ProductDetailsEntity {
  final List<String> features;
  final List<ProductColor> colors;
  final List<String> sizes;
  final List<String> images;
  final String category;
  final int stock;
  final num ratings;
  final int reviews;

  ProductDetailsEntity({
    required this.colors,
    required this.ratings,
    required this.reviews,
    required this.features,
    required this.images,
    required this.category,
    required this.stock,
    required this.sizes,
  });

  factory ProductDetailsEntity.fromJson(Map<String, dynamic> json) {
    return ProductDetailsEntity(
      features: List<String>.from(json['features']),
      colors:
          (json['colors'] as List)
              .map((e) => ProductColor.fromJson(e as Map<String, dynamic>))
              .toList(),
      sizes: List<String>.from(json['sizes']),
      images: List<String>.from(json['images']),
      category: json['category'] as String,
      stock: json['stock'] as int,
      ratings: json['ratings'] as num,
      reviews: json['reviews'] as int,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'features': features,
      'colors': colors.map((e) => e.toJson()).toList(),
      'sizes': sizes,
      'images': images,
      'category': category,
      'stock': stock,
      'ratings': ratings,
      'reviews': reviews,
    };
  }
}

class ProductColor {
  final String name;
  final String hexCode;

  ProductColor({required this.name, required this.hexCode});

  factory ProductColor.fromJson(Map<String, dynamic> json) {
    return ProductColor(
      name: json['name'] as String,
      hexCode: json['hexCode'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'hexCode': hexCode};
  }
}
