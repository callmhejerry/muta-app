import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/user_app/features/diet/data/models/diet_response_dto.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/active_diet_plan_entity.dart';

part 'active_diet_response_dto.freezed.dart';
part 'active_diet_response_dto.g.dart';

@Freezed(toJson: false)
abstract class ActiveDietResponseDto with _$ActiveDietResponseDto {
  const ActiveDietResponseDto._();

  const factory ActiveDietResponseDto({
    @JsonKey(name: '_id') required String id,
    @JsonKey(defaultValue: 0) required int progress,
    @JsonKey(defaultValue: '') required String status,
    @JsonKey(name: 'dailyMealBreakdown', defaultValue: [])
    required List<DailyMealBreakdownDto> dailyMealBreakdownDto,
    @JsonKey(name: 'dietId') required DietResponseDto dietPlanEntity,
    required DateTime startDate,
    required DateTime endDate,
    @JsonKey(defaultValue: 0) required int daysCompleted,
    @JsonKey(name: 'usersOnDietCount', defaultValue: 0) required int totalUsers,
    @JsonKey(name: 'numberOfRatings', defaultValue: 0) required int totalRating,
  }) = _ActiveDietResponseDto;

  factory ActiveDietResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ActiveDietResponseDtoFromJson(json);

  static ActiveDietResponseDto fromCustomJson(Map<String, dynamic> json) {
    try {
      return ActiveDietResponseDto.fromJson(json);
    } catch (e) {
      throw "Format Exception: unable to format start date or end date: $e";
    }
  }

  static List<ActiveDietResponseDto> fromList(List diets) {
    return diets
        .map(
          (d) =>
              ActiveDietResponseDto.fromCustomJson(d as Map<String, dynamic>),
        )
        .toList();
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
      endTime: endDate.toLocal(),
      startTime: startDate.toLocal(),
      totalRating: totalRating,
      totalUsers: totalUsers,
    );
  }
}
