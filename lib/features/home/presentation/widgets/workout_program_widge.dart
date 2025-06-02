import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_text.dart';

class WorkoutProgramWidget extends StatelessWidget {
  const WorkoutProgramWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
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
    );
  }
}
