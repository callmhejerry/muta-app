import 'package:muta_app/features/diet/data/dto/diet_response_dto.dart';

class ActiveDietResponseDto {
  final String id;
  final int progress;
  final String status;
  final List<DailyMealBreakdownDto> dailyMealBreakdownDto;
  final DateTime startDate;
  final DateTime endDate;

  ActiveDietResponseDto({
    required this.dailyMealBreakdownDto,
    required this.endDate,
    required this.id,
    required this.progress,
    required this.startDate,
    required this.status,
  });

  factory ActiveDietResponseDto.fromJson(Map<String, dynamic> json) {
    try {
      return ActiveDietResponseDto(
        dailyMealBreakdownDto: List.generate(
          (json['dailyMealBreakdown'] as List).length,
          (index) {
            final e = (json['dailyMealBreakdown'] as List)[index];
            return DailyMealBreakdownDto.fromJson(e as Map<String, dynamic>);
          },
        ),
        endDate: DateTime.parse(json['endDate']),
        id: json['_id'],
        progress: json['progress'],
        startDate: DateTime.parse(json['startDate']),
        status: json['status'],
      );
    } on FormatException {
      throw "Format Exception: unable to format start date or end date";
    }
  }
}
