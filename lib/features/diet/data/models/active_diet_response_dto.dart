import 'package:json_annotation/json_annotation.dart';
import 'package:muta_app/features/diet/data/models/diet_response_dto.dart';
import 'package:muta_app/features/diet/domain/entities/active_diet_plan_entity.dart';

part 'active_diet_response_dto.g.dart';

@JsonSerializable(createToJson: false)
class ActiveDietResponseDto {
  @JsonKey(name: '_id')
  final String id;
  @JsonKey(defaultValue: 0)
  final int progress;
  @JsonKey(defaultValue: '')
  final String status;
  @JsonKey(name: 'dailyMealBreakdown', defaultValue: [])
  final List<DailyMealBreakdownDto> dailyMealBreakdownDto;
  @JsonKey(name: 'dietId')
  final DietResponseDto dietPlanEntity;
  final DateTime startDate;
  final DateTime endDate;
  @JsonKey(defaultValue: 0)
  final int daysCompleted;
  @JsonKey(name: 'usersOnDietCount', defaultValue: 0)
  final int totalUsers;
  @JsonKey(name: 'numberOfRatings', defaultValue: 0)
  final int totalRating;

  ActiveDietResponseDto({
    required this.dailyMealBreakdownDto,
    required this.endDate,
    required this.id,
    required this.progress,
    required this.startDate,
    required this.status,
    required this.daysCompleted,
    required this.totalRating,
    required this.totalUsers,
    required this.dietPlanEntity,
  });

  factory ActiveDietResponseDto.fromJson(Map<String, dynamic> json) {
    // Handling start/end date parsing via factory since json_serializable might throw format exceptions on bad data if not custom
    try {
      return _$ActiveDietResponseDtoFromJson(json);
    } catch (e) {
      throw "Format Exception: unable to format start date or end date: $e";
    }
  }

  static List<ActiveDietResponseDto> fromList(List diets) {
    return diets.map((d) => ActiveDietResponseDto.fromJson(d as Map<String, dynamic>)).toList();
  }

  ActiveDietPlanEntity toEntity() {
    return ActiveDietPlanEntity(
      daysCompleted: daysCompleted,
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
