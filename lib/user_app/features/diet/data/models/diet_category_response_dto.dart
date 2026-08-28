import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/diet_category_entity.dart';

part 'diet_category_response_dto.freezed.dart';
part 'diet_category_response_dto.g.dart';

@Freezed(toJson: false)
abstract class DietCategoryResponseDto with _$DietCategoryResponseDto {
  const DietCategoryResponseDto._();

  const factory DietCategoryResponseDto({
    @JsonKey(name: '_id', defaultValue: '') required String id,
    @JsonKey(defaultValue: '') required String title,
  }) = _DietCategoryResponseDto;

  factory DietCategoryResponseDto.fromJson(Map<String, dynamic> json) =>
      _$DietCategoryResponseDtoFromJson(json);

  static List<DietCategoryResponseDto> toList(List<dynamic> jsonList) {
    return jsonList
        .map(
          (json) =>
              DietCategoryResponseDto.fromJson(json as Map<String, dynamic>),
        )
        .toList();
  }

  DietCategoryEntity toDietCategoryEntity() {
    return DietCategoryEntity(id: id, title: title);
  }
}
