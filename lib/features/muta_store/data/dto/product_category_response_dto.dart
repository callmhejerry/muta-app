class ProductCategoryResponseDto {
  final String title;
  ProductCategoryResponseDto({required this.title});

  factory ProductCategoryResponseDto.fromJson(Map<String, dynamic> json) {
    return ProductCategoryResponseDto(title: json['title']);
  }

  static List<ProductCategoryResponseDto> toList(List categories) {
    return categories
        .map((category) => ProductCategoryResponseDto.fromJson(category))
        .toList();
  }
}
