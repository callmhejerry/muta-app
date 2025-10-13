import 'package:equatable/equatable.dart';
import 'package:muta_app/features/muta_store/entities/product_category_entity.dart';
import 'package:muta_app/features/muta_store/entities/product_entity.dart';

class ProductVariantEntity extends Equatable {
  final String id;
  final String sku;
  final String color;
  final String size;
  final int stock;
  final num price;

  final String? image;

  const ProductVariantEntity({
    required this.color,
    required this.id,
    required this.image,
    required this.price,
    required this.size,
    required this.sku,
    required this.stock,
  });

  factory ProductVariantEntity.fromJson(Map<String, dynamic> json) {
    return ProductVariantEntity(
      color: json['color'],
      id: json['id'],
      image: json['image'],
      price: json['price'],
      size: json['size'],
      sku: json['sku'],
      stock: json['stock'],
    );
  }

  static List<ProductVariantEntity> toList(List variants) {
    return variants.map((v) => ProductVariantEntity.fromJson(v)).toList();
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sku': sku,
      'color': color,
      'size': size,
      'stock': stock,
      'price': price,
      'image': image,
    };
  }

  static final sample = ProductVariantEntity(
    color: 'Blue',
    id: "1232",
    image: null,
    price: 1200,
    size: '20',
    sku: 'fddfd',
    stock: 2,
  );

  @override
  List<Object?> get props => [sku];
}

class ProductDetailsEntity {
  final List<String> features;
  final ProductCategoryEntity category;
  final int stock;
  final num ratings;
  final List<ProductVariantEntity> productVariants;
  final int reviews;
  final ProductOptions options;

  List<String?> get images =>
      productVariants
          .where((e) => e.image != null)
          .map((v) => v.image)
          .toList();

  ProductDetailsEntity({
    required this.ratings,
    required this.reviews,
    required this.features,
    required this.category,
    required this.options,
    required this.stock,
    required this.productVariants,
  });

  static final sample = ProductDetailsEntity(
    ratings: 10,
    reviews: 12,
    features: ['omo', 'omo'],
    category: ProductCategoryEntity(id: "", title: "title"),
    stock: 20,
    options: ProductOptions.sample,
    productVariants: [],
  );

  factory ProductDetailsEntity.fromJson(Map<String, dynamic> json) {
    return ProductDetailsEntity(
      options: ProductOptions.fromJson(json['options']),
      productVariants: ProductVariantEntity.toList(json['productVariants']),
      features: List<String>.from(json['features']),
      category: ProductCategoryEntity.fromJson(json['category']),
      stock: json['stock'] as int,
      ratings: json['ratings'] as num,
      reviews: json['reviews'] as int,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'features': features,
      'productVariants': productVariants.map((pv) => pv.toJson()).toList(),
      'category': category.toJson(),
      'stock': stock,
      'ratings': ratings,
      'options': options.toJson(),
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
