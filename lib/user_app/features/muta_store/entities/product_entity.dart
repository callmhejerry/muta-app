import 'package:flutter/widgets.dart';
import 'package:muta_app/user_app/features/muta_store/entities/product_category_entity.dart';
import 'package:muta_app/user_app/features/muta_store/entities/product_details_entity.dart';

class ProductOptions {
  final List<String> colors;
  final List<String> sizes;

  ProductOptions({required this.colors, required this.sizes});

  factory ProductOptions.fromJson(Map<String, dynamic> json) {
    return ProductOptions(
      colors: List<String>.from(json['colors']),
      sizes: List<String>.from(json['sizes']),
    );
  }

  static final sample = ProductOptions(
    colors: ['red', 'yellow', 'blue'],
    sizes: ['20', '30', '40', '50'],
  );

  Map<String, dynamic> toJson() {
    return {'colors': colors, 'sizes': sizes};
  }
}

class ProductEntity extends ChangeNotifier {
  final String id;
  final String name;
  final String description;
  final double price;
  final String? productImage;
  final ProductDetailsEntity productDetailsEntity;
  bool isFavorite;

  ProductEntity({
    required this.description,
    required this.name,
    required this.price,
    required this.productImage,
    required this.productDetailsEntity,
    required this.id,
    required this.isFavorite,
  });

  void toggleFavorite(bool toggle) {
    isFavorite = toggle;
    notifyListeners();
  }

  factory ProductEntity.fromJson(Map<String, dynamic> json) {
    return ProductEntity(
      id: json['id'] as String,
      name: json['name'] as String,
      isFavorite: json['isFavorite'],
      description: json['description'] as String,
      price: json['price'],
      productImage: json['productImage'] as String?,
      productDetailsEntity: ProductDetailsEntity.fromJson(
        json['productDetailsEntity'] as Map<String, dynamic>,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'isFavorite': isFavorite,
      'price': price,
      'productImage': productImage,
      'productDetailsEntity': productDetailsEntity.toJson(),
    };
  }

  static ProductEntity sample = ProductEntity(
    isFavorite: false,
    description:
        "These sleek kicks feature a breathable mesh upper, responsive cushioning, and a durable rubber outsole. Perfect for running, training, or everyday wear, the Air Max Pulse delivers comfort and support with every step.",
    name: "Nike Joyride Run Flnit",
    price: 25000,
    productImage: null,
    productDetailsEntity: ProductDetailsEntity(
      options: ProductOptions.sample,
      ratings: 4.5,
      category: ProductCategoryEntity(id: "", title: "title"),
      stock: 43,
      reviews: 343233243,
      productVariants: [
        ProductVariantEntity(
          color: "Red",
          id: "23243",
          image: null,
          price: 20000,
          size: "40",
          sku: "red-shoe",
          stock: 2,
        ),
      ],
      features: [
        "Air Max Cushining: provides a smooth ride and responsive feel",
        'Breathable Mesh Upper: Keeps feet cool and dry',
        'Durable Rubber Outsole: Offers traction and long lastin wear',
      ],
    ),
    id: '12345',
  );

  static List<ProductEntity> samples = List.generate(
    10,
    (index) => ProductEntity.sample,
  );
}
