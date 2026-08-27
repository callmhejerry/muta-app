import 'package:json_annotation/json_annotation.dart';
import 'package:muta_app/features/diet/domain/entities/diet_category_entity.dart';

part 'diet_category_response_dto.g.dart';

@JsonSerializable(createToJson: false)
class DietCategoryResponseDto {
  @JsonKey(name: '_id', defaultValue: '')
  final String id;
  @JsonKey(defaultValue: '')
  final String title;

  DietCategoryResponseDto({required this.id, required this.title});

  factory DietCategoryResponseDto.fromJson(Map<String, dynamic> json) => _$DietCategoryResponseDtoFromJson(json);

  static List<DietCategoryResponseDto> toList(List<dynamic> jsonList) {
    return jsonList
        .map((json) => DietCategoryResponseDto.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  DietCategoryEntity toDietCategoryEntity() {
    return DietCategoryEntity(id: id, title: title);
  }
}
