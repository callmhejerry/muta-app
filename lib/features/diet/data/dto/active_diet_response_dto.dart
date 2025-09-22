import 'package:muta_app/features/diet/data/dto/diet_response_dto.dart';
import 'package:muta_app/features/diet/entities/active_diet_plan_entity.dart';
import 'package:muta_app/features/diet/entities/diet_plan_entity.dart';

class ActiveDietResponseDto {
  final String id;
  final int progress;
  final String status;
  final List<DailyMealBreakdownDto> dailyMealBreakdownDto;
  final DietResponseDto dietPlanEntity;
  final DateTime startDate;
  final DateTime endDate;
  final int daysPassed;
  final int totalUsers;
  final int totalRating;

  ActiveDietResponseDto({
    required this.dailyMealBreakdownDto,
    required this.endDate,
    required this.id,
    required this.progress,
    required this.startDate,
    required this.status,
    required this.daysPassed,
    required this.totalRating,
    required this.totalUsers,
    required this.dietPlanEntity,
  });

  factory ActiveDietResponseDto.fromJson(Map<String, dynamic> json) {
    try {
      return ActiveDietResponseDto(
        dietPlanEntity: DietResponseDto.fromJson(json['dietId']),
        daysPassed: json['daysPassed'] ?? 0,
        totalRating: json['numberOfRatings'] ?? 0,
        totalUsers: json['usersOnDietCount'] ?? 0,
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

  static List<ActiveDietResponseDto> fromList(List diets) {
    return diets.map((d) => ActiveDietResponseDto.fromJson(d)).toList();
  }

  ActiveDietPlanEntity toEntity() {
    return ActiveDietPlanEntity(
      daysPassed: daysPassed,
      dietPlan: dietPlanEntity.toDietEntity(),
      mealPlans: List.generate(dailyMealBreakdownDto.length, (index) {
        final dmb = dailyMealBreakdownDto[index];
        return dmb.toDailyMealBreakdownEntity(dayNumber: index + 1);
      }),
      status: status,
      endTime: endDate,
      startTime: startDate,
      totalRating: totalRating,
      totalUsers: totalUsers,
    );
  }
}
