import 'package:muta_app/features/muta_store/entities/product_details_entity.dart';
import 'package:muta_app/features/muta_store/entities/product_entity.dart';

class ProductResponseDto {
  final List<String> keyFeatures;
  final double rating;
  final int numReviews;
  final String id;
  final String title;
  final int price;
  final String category;
  final List<String> color;
  final List<String> size;
  final int stock;
  final String description;
  final ImageDto image;
  final String createdAt;
  final String updatedAt;
  final int v;
  final List<dynamic> images;
  final List<dynamic> reviews;

  ProductResponseDto({
    required this.keyFeatures,
    required this.rating,
    required this.numReviews,
    required this.id,
    required this.title,
    required this.price,
    required this.category,
    required this.color,
    required this.size,
    required this.stock,
    required this.description,
    required this.image,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    required this.images,
    required this.reviews,
  });

  factory ProductResponseDto.fromJson(Map<String, dynamic> json) {
    return ProductResponseDto(
      keyFeatures: List<String>.from(json['keyFeatures']),
      rating: (json['rating'] as num).toDouble(),
      numReviews: json['numReviews'] as int,
      id: json['_id'] as String,
      title: json['title'] as String,
      price: json['price'] as int,
      category: json['category'] as String,
      color: List<String>.from(json['color']),
      size: List<String>.from(json['size']),
      stock: json['stock'] as int,
      description: json['description'] as String,
      image: ImageDto.fromJson(json['image']),
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
      v: json['__v'] as int,
      images: json['images'] as List<dynamic>,
      reviews: json['reviews'] as List<dynamic>,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'keyFeatures': keyFeatures,
      'rating': rating,
      'numReviews': numReviews,
      '_id': id,
      'title': title,
      'price': price,
      'category': category,
      'color': color,
      'size': size,
      'stock': stock,
      'description': description,
      'image': image.toJson(),
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': v,
      'images': images,
      'reviews': reviews,
    };
  }

  static List<ProductResponseDto> toList(List products) {
    return products
        .map((product) => ProductResponseDto.fromJson(product))
        .toList();
  }

  ProductEntity toProductEntity() {
    return ProductEntity(
      description: description,
      name: title,
      price: price.toDouble(),
      productImage: image.imageUrl,
      productDetailsEntity: ProductDetailsEntity(
        colors:
            color.map((c) => ProductColor(name: c, hexCode: "FF22FF")).toList(),
        ratings: rating,
        reviews: numReviews,
        features: keyFeatures,
        images: List<String>.from(images),
        category: category,
        stock: stock,
        sizes: size,
      ),
      id: id,
    );
  }
}

class ImageDto {
  final String imageUrl;
  final String publicId;

  ImageDto({required this.imageUrl, required this.publicId});

  factory ImageDto.fromJson(Map<String, dynamic> json) {
    return ImageDto(
      imageUrl: json['imageUrl'] as String,
      publicId: json['publicId'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'imageUrl': imageUrl, 'publicId': publicId};
  }
}
