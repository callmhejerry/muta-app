import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/features/home/blocs/daily_challenge_bloc/daily_challenge_bloc.dart';
import 'package:muta_app/features/home/blocs/weekly_challenge_bloc/weekly_challenge_bloc.dart';
import 'package:muta_app/features/home/entities/daily_challenge.dart';
import 'package:muta_app/features/home/entities/weekly_challenge_entity.dart';
import 'package:muta_app/features/home/presentation/widgets/daily_challenge_card.dart';
import 'package:muta_app/features/home/presentation/widgets/weekly_challenge_card.dart';

class ChallengeRow extends StatelessWidget {
  const ChallengeRow({super.key});

  @override
  Widget build(BuildContext context) {
    final dailyChallenge = context
        .select<DailyChallengeBloc, DailyChallengeEntity?>(
          (bloc) => bloc.state.dailyChallengeEntity,
        );

    final weeklyChallenge = context
        .select<WeeklyChallengeBloc, WeeklyChallengeEntity?>(
          (bloc) => bloc.state.weeklyChallengeEntity,
        );
    return Row(
      children: [
        if (dailyChallenge != null)
          Expanded(
            child: DailyChallengeCard(dailyChallengeEntity: dailyChallenge),
          ),
        if (dailyChallenge != null && weeklyChallenge != null)
          const SizedBox(width: 19),
        if (weeklyChallenge != null)
          Expanded(
            child: WeeklyChallengeCard(weeklyChallengeEntity: weeklyChallenge),
          ),
      ],
    );
  }
}
