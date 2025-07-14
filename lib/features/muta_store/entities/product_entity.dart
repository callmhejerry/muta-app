import 'package:muta_app/features/muta_store/entities/product_details_entity.dart';

class ProductEntity {
  final String id;
  final String name;
  final String description;
  final double price;
  final String? productImage;
  final ProductDetailsEntity productDetailsEntity;

  ProductEntity({
    required this.description,
    required this.name,
    required this.price,
    required this.productImage,
    required this.productDetailsEntity,
    required this.id,
  });

  factory ProductEntity.fromJson(Map<String, dynamic> json) {
    return ProductEntity(
      id: json['id'] as String,
      name: json['name'] as String,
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
      'price': price,
      'productImage': productImage,
      'productDetailsEntity': productDetailsEntity.toJson(),
    };
  }

  static ProductEntity sample = ProductEntity(
    description:
        "These sleek kicks feature a breathable mesh upper, responsive cushioning, and a durable rubber outsole. Perfect for running, training, or everyday wear, the Air Max Pulse delivers comfort and support with every step.",
    name: "Nike Joyride Run Flnit",
    price: 25000,
    productImage: null,
    productDetailsEntity: ProductDetailsEntity(
      ratings: 4.5,
      category: "Shoes",
      stock: 43,
      reviews: 343233243,
      images: List.generate(
        4,
        (index) =>
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRQPd9rxSyLvQEvW8TqQ6T_5Z5xhyeKFoUnAw&s",
      ),
      colors: [ProductColor(name: "Red", hexCode: "FF2F2F")],
      features: [
        "Air Max Cushining: provides a smooth ride and responsive feel",
        'Breathable Mesh Upper: Keeps feet cool and dry',
        'Durable Rubber Outsole: Offers traction and long lastin wear',
      ],
      sizes: ['40', "42", '43', '45'],
    ),
    id: '12345',
  );

  static List<ProductEntity> samples = List.generate(
    10,
    (index) => ProductEntity.sample,
  );
}
