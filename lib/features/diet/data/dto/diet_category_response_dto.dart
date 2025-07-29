import 'package:muta_app/features/diet/entities/diet_category_entity.dart';

class DietCategoryResponseDto {
  final dynamic id;
  final dynamic title;

  DietCategoryResponseDto({required this.id, required this.title});

  factory DietCategoryResponseDto.fromJson(Map<String, dynamic> json) {
    return DietCategoryResponseDto(id: json['_id'], title: json['title']);
  }

  static List<DietCategoryResponseDto> toList(List<dynamic> jsonList) {
    return jsonList
        .map((json) => DietCategoryResponseDto.fromJson(json))
        .toList();
  }

  DietCategoryEntity toDietCategoryEntity() {
    return DietCategoryEntity(id: id.toString(), title: title.toString());
  }
}
