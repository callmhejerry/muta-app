import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/workout_plans/entities/workout_exercise_entity.dart';

class WorkoutProgramWidget extends StatelessWidget {
  final WorkoutExerciseEntity workoutExerciseEntity;
  final VoidCallback? onTap;
  const WorkoutProgramWidget({
    super.key,
    required this.workoutExerciseEntity,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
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
              child:
                  workoutExerciseEntity.image != null
                      ? CachedNetworkImage(
                        height: 58,
                        width: 58,
                        fit: BoxFit.cover,
                        imageUrl: workoutExerciseEntity.image!,
                        errorWidget: (context, url, error) {
                          return Image.asset(
                            'assets/images/yoga-woman.jpg',
                            height: 58,
                            width: 58,
                            fit: BoxFit.cover,
                          );
                        },
                      )
                      : Image.asset(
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
                    workoutExerciseEntity.name,
                    style: AppText.bodyBase.copyWith(color: Colors.white),
                  ),
                  if (workoutExerciseEntity.set != null &&
                      workoutExerciseEntity.reps != null)
                    Text(
                      '${workoutExerciseEntity.set} sets × ${workoutExerciseEntity.reps} reps',
                      style: AppText.smallText.copyWith(
                        color: Colors.white.withValues(alpha: .5),
                      ),
                    )
                  else if (workoutExerciseEntity.durationInSecs != null)
                    Text(
                      () {
                        final duration = Duration(
                          seconds: workoutExerciseEntity.durationInSecs!,
                        );
                        final minutes = duration.inMinutes;
                        final seconds = duration.inSeconds % 60;
                        return "$minutes:${seconds.toString().padLeft(2, '0')}";
                      }(),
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
