import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';

import '../../../user_profile/presentation/user_profile_route/user_profile_route.dart';
import '../../blocs/quick_insights_cubit/quick_insights_cubit.dart';
import '../../domain/entities/quick_insight.dart';
import '../../blocs/user_bottom_navigation_bloc/user_bottom_navigation_bloc.dart';
import '../route/home_route.dart';

class QuickInsightsSection extends StatelessWidget {
  const QuickInsightsSection({super.key});

  void _runAction(BuildContext context, QuickInsight insight) {
    switch (insight.actionType) {
      case 'log_water':
      case 'log_sleep':
      case 'log_weight':
        const AnalysisRoute().push(context);
        break;
      case 'continue_workout':
      case 'browse_workouts':
        context.read<UserBottomNavigationBloc>().onTap(
          context: context,
          index: 2,
        );
        break;
      case 'daily_challenge':
        const DailyChallengeRoute().push(context);
        break;
      default:
        const AnalysisRoute().push(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuickInsightsCubit, QuickInsightsState>(
      builder: (context, state) {
        final insights = state.insights;
        final actionable = insights.where((i) => i.actionType != null).take(3);
        if (insights.isEmpty) return const SizedBox.shrink();

        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(7),
            border: Border.all(color: const Color(0xffE9E9E9)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.tips_and_updates_outlined,
                    size: 18,
                    color: AppColors.accent,
                  ),
                  const Gap(6),
                  Expanded(
                    child: Text(
                      state.headline,
                      style: AppText.smallText.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const Gap(12),
              ...(actionable.isEmpty ? insights.take(2) : actionable).map(
                (insight) => _InsightRow(
                  insight: insight,
                  onAction: () => _runAction(context, insight),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _InsightRow extends StatelessWidget {
  final QuickInsight insight;
  final VoidCallback onAction;
  const _InsightRow({required this.insight, required this.onAction});

  Color get _color => switch (insight.status) {
    'good' => const Color(0xff00C49A),
    'attention' => AppColors.accent,
    _ => AppColors.primaryColor,
  };

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 6,
            height: 36,
            decoration: BoxDecoration(
              color: _color,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const Gap(10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${insight.title} · ${insight.value}',
                  style: AppText.tinyText.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.brandBlack,
                  ),
                ),
                Text(
                  insight.message,
                  style: AppText.tinyText.copyWith(color: AppColors.neutrals),
                ),
                if (insight.progress != null) ...[
                  const Gap(4),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: insight.progress! / 100,
                      minHeight: 4,
                      color: _color,
                      backgroundColor: _color.withValues(alpha: .15),
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (insight.actionType != null && insight.actionLabel != null) ...[
            const Gap(8),
            TextButton(
              onPressed: onAction,
              style: TextButton.styleFrom(
                visualDensity: VisualDensity.compact,
                foregroundColor: AppColors.primaryColor,
              ),
              child: Text(insight.actionLabel!),
            ),
          ],
        ],
      ),
    );
  }
}
