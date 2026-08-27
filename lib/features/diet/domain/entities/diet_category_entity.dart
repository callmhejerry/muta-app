import 'package:freezed_annotation/freezed_annotation.dart';

part 'diet_category_entity.freezed.dart';

@freezed
abstract class DietCategoryEntity with _$DietCategoryEntity {
  const factory DietCategoryEntity({
    required String title,
    required String id,
  }) = _DietCategoryEntity;
}
