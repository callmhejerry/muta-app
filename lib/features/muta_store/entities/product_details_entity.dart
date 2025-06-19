class ProductDetailsEntity {
  final String name;
  final String description;
  final String price;
  final List<String>? features;
  final List<ProductColor>? colors;
  final List<num> sizes;

  ProductDetailsEntity({
    required this.colors,
    required this.description,
    required this.features,
    required this.name,
    required this.price,
    required this.sizes,
  });
}

class ProductColor {
  final String name;
  final String hexCode;

  ProductColor({required this.name, required this.hexCode});
}
