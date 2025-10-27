import 'package:muta_app/features/muta_store/data/dto/product_category_response_dto.dart';
import 'package:muta_app/features/muta_store/entities/product_details_entity.dart';
import 'package:muta_app/features/muta_store/entities/product_entity.dart';

class ProductResponseDto {
  final String id;
  final String title;
  final double price;
  final ProductCategoryResponseDto category;
  final String description;
  final List<String> keyFeatures;
  final List<Variation> variations;
  final List<ProductImage> images;
  final double rating;
  final int numReviews;
  final List<Review> reviews;
  final bool isFavorite;

  ProductResponseDto({
    required this.id,
    required this.title,
    required this.price,
    required this.isFavorite,
    required this.category,
    required this.description,
    required this.keyFeatures,
    required this.variations,
    required this.images,
    required this.rating,
    required this.numReviews,
    required this.reviews,
  });

  factory ProductResponseDto.fromJson(Map<String, dynamic> json) {
    return ProductResponseDto(
      id: json['_id'],
      isFavorite: json['isFavorite'] ?? false,
      title: json['title'],
      price: (json['price'] as num).toDouble(),
      category:
          json['category'] is String
              ? ProductCategoryResponseDto(title: "", id: json['category'])
              : ProductCategoryResponseDto.fromJson(json['category']),
      description: json['description'],
      keyFeatures: List<String>.from(json['keyFeatures'] ?? []),
      variations:
          (json['variations'] as List<dynamic>)
              .map((v) => Variation.fromJson(v))
              .toList(),
      images:
          (json['images'] as List<dynamic>)
              .map((i) => ProductImage.fromJson(i))
              .toList(),
      rating: (json['rating'] as num).toDouble(),
      numReviews: json['numReviews'],
      reviews:
          (json['reviews'] as List<dynamic>)
              .map((r) => Review.fromJson(r))
              .toList(),
    );
  }

  ProductOptions getOptions(List<Variation> variants) {
    final colors = <String>{};
    final sizes = <String>{};

    for (var variant in variants) {
      colors.add(variant.color);
      sizes.add(variant.size);
    }

    return ProductOptions(colors: colors.toList(), sizes: sizes.toList());
  }

  ProductEntity toProductEntity() {
    return ProductEntity(
      description: description,
      isFavorite: isFavorite,
      name: title,
      price: price,
      productImage: images.firstOrNull?.imageUrl,
      productDetailsEntity: ProductDetailsEntity(
        options: getOptions(variations),
        productVariants: variations.map((v) => v.toVariantEntity()).toList(),
        ratings: rating,
        reviews: numReviews,
        features: keyFeatures,
        category: category.toProductCategoryEntity(),
        stock: variations.firstOrNull?.stock ?? 0,
      ),
      id: id,
    );
  }

  static List<ProductResponseDto> toList(List products) {
    return products.map((p) => ProductResponseDto.fromJson(p)).toList();
  }
}

class Variation {
  final String color;
  final String size;
  final int stock;
  final double price;
  final String sku;
  final List<ProductImage> images;
  final String id;

  Variation({
    required this.color,
    required this.size,
    required this.stock,
    required this.price,
    required this.sku,
    required this.id,
    required this.images,
  });

  factory Variation.fromJson(Map<String, dynamic> json) {
    return Variation(
      color: json['color'],
      id: json['_id'] ?? '',
      size: json['size'],
      stock: json['stock'],
      price: (json['price'] as num).toDouble(),
      sku: json['sku'],
      images:
          (json['images'] as List<dynamic>)
              .map((i) => ProductImage.fromJson(i))
              .toList(),
    );
  }

  ProductVariantEntity toVariantEntity() {
    return ProductVariantEntity(
      color: color,
      id: id,
      image: images.firstOrNull?.imageUrl,
      price: price,
      size: size,
      sku: sku,
      stock: stock,
    );
  }
}

class ProductImage {
  final String imageUrl;
  final String publicId;

  ProductImage({required this.imageUrl, required this.publicId});

  factory ProductImage.fromJson(Map<String, dynamic> json) {
    return ProductImage(imageUrl: json['imageUrl'], publicId: json['publicId']);
  }
}

class Review {
  final String user;
  final String comment;
  final double rating;
  final DateTime createdAt;

  Review({
    required this.user,
    required this.comment,
    required this.rating,
    required this.createdAt,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      user: json['user'],
      comment: json['comment'],
      rating: (json['rating'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt']).toLocal(),
    );
  }
}
