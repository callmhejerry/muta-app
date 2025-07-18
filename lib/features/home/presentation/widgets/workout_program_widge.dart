import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_session_bloc/workout_session_state.dart';
import 'package:muta_app/features/workout_plans/entities/workout_plan_entity.dart';
import 'package:muta_app/features/workout_plans/presentation/widgets/workout_detail_bottomsheet.dart';

class WorkoutProgramWidget extends StatelessWidget {
  final int index;
  final WorkoutPlanEntity workoutPlanEntity;
  const WorkoutProgramWidget({
    super.key,
    required this.index,
    required this.workoutPlanEntity,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        showModalBottomSheet(
          context: context,

          isScrollControlled: true,
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * .9,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(45),
              topRight: Radius.circular(45),
            ),
          ),
          builder: (context) {
            return WorkoutDetailBottomSheet(
              index: index,
              workoutExerciseInstructionType:
                  WorkoutExerciseInstructionType.animation,
              workoutPlanEntity: workoutPlanEntity,
              workoutSessionBloc: null,
            );
          },
        );
      },
      child: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(7),
          color: Color(0xff3B434C),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(7),
              child: Image.asset(
                'assets/images/yoga-woman.jpg',
                height: 58,
                width: 58,
                fit: BoxFit.cover,
              ),
            ),
            Gap(12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 3,
                children: [
                  Text(
                    'Bodyweight Squats',
                    style: AppText.bodyBase.copyWith(color: Colors.white),
                  ),
                  Text(
                    '3 sets × 15 reps',
                    style: AppText.smallText.copyWith(
                      color: Colors.white.withValues(alpha: .5),
                    ),
                  ),
                ],
              ),
            ),
            ClipOval(
              child: Container(
                height: 28,
                width: 28,
                decoration: BoxDecoration(color: Color(0xff041931)),
                child: Center(
                  child: Icon(Icons.play_arrow, color: Colors.white, size: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
