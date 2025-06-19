class ProductEntity {
  final String name;
  final String description;
  final String price;
  final String? productImage;

  ProductEntity({
    required this.description,
    required this.name,
    required this.price,
    required this.productImage,
  });
}
