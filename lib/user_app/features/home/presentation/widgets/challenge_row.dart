import 'package:flutter/material.dart';
import 'package:muta_app/user_app/features/home/domain/entities/daily_challenge.dart';
import 'package:muta_app/user_app/features/home/domain/entities/weekly_challenge_entity.dart';
import 'package:muta_app/user_app/features/home/presentation/widgets/daily_challenge_card.dart';
import 'package:muta_app/user_app/features/home/presentation/widgets/weekly_challenge_card.dart';

class ChallengeRow extends StatelessWidget {
  final DailyChallengeEntity? dailyChallenge;
  final WeeklyChallengeEntity? weeklyChallenge;
  const ChallengeRow({
    super.key,
    required this.dailyChallenge,
    required this.weeklyChallenge,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (dailyChallenge != null)
          Expanded(
            child: DailyChallengeCard(dailyChallengeEntity: dailyChallenge!),
          ),
        if (dailyChallenge != null && weeklyChallenge != null)
          const SizedBox(width: 19),
        if (weeklyChallenge != null)
          Expanded(
            child: WeeklyChallengeCard(weeklyChallengeEntity: weeklyChallenge!),
          ),
      ],
    );
  }
}
