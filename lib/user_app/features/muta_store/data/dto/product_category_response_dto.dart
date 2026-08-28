import 'package:muta_app/user_app/features/muta_store/entities/product_category_entity.dart';

class ProductCategoryResponseDto {
  final String title;
  final String id;
  ProductCategoryResponseDto({required this.title, required this.id});

  factory ProductCategoryResponseDto.fromJson(Map<String, dynamic> json) {
    return ProductCategoryResponseDto(title: json['title'], id: json['_id']);
  }

  static List<ProductCategoryResponseDto> toList(List categories) {
    return categories
        .map((category) => ProductCategoryResponseDto.fromJson(category))
        .toList();
  }

  ProductCategoryEntity toProductCategoryEntity() {
    return ProductCategoryEntity(id: id, title: title);
  }
}
