class LogWeightAndHeightResponseDto {
  final dynamic unit;
  final dynamic value;

  LogWeightAndHeightResponseDto({required this.unit, required this.value});

  factory LogWeightAndHeightResponseDto.fromJson(Map<String, dynamic> json) {
    return LogWeightAndHeightResponseDto(
      unit: json['unit'],
      value: json['value'],
    );
  }
}
