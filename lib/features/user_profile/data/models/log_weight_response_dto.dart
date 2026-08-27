import 'package:freezed_annotation/freezed_annotation.dart';

part 'log_weight_response_dto.freezed.dart';
part 'log_weight_response_dto.g.dart';

@freezed
abstract class LogWeightAndHeightResponseDto with _$LogWeightAndHeightResponseDto {
  const factory LogWeightAndHeightResponseDto({
    required dynamic unit,
    required dynamic value,
  }) = _LogWeightAndHeightResponseDto;

  factory LogWeightAndHeightResponseDto.fromJson(Map<String, dynamic> json) =>
      _$LogWeightAndHeightResponseDtoFromJson(json);
}
