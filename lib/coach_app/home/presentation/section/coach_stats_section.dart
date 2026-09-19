import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/shared_features/coach/bloc/coach_stats_bloc/coach_stats_bloc.dart';
import 'package:muta_app/shared_features/coach/bloc/coach_stats_bloc/coach_stats_bloc_state.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared_features/coach/bloc/coach_stats_bloc/coach_stats_bloc_event.dart';
import '../../../../shared_features/coach/domain/entities/coach_stats.dart';
import '../../../../user_app/features/home/presentation/widgets/stats_card.dart';

class CoachStatsSection extends StatefulWidget {
  const CoachStatsSection({super.key});

  @override
  State<CoachStatsSection> createState() => _CoachStatsSectionState();
}

class _CoachStatsSectionState extends State<CoachStatsSection> {
  late final CoachStatsBloc bloc;

  @override
  void initState() {
    super.initState();
    bloc = context.read<CoachStatsBloc>();
    bloc.add(GetCoachStats(statsDay: bloc.state.selectedStatDay));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CoachStatsBloc, CoachStatsBlocState>(
      builder: (context, state) {
        final coachStats = state.stats[state.selectedStatDay]?.data;

        return Column(
          crossAxisAlignment: .start,
          children: [
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: .horizontal,
                padding: .symmetric(horizontal: 20),
                itemBuilder: (context, index) {
                  final statsDay = StatsDay.values[index];
                  final isSelected = statsDay == state.selectedStatDay;
                  return InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      bloc.add(GetCoachStats(statsDay: statsDay));
                    },
                    child: Container(
                      padding: .symmetric(horizontal: 14, vertical: 8),
                      alignment: .center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: isSelected ? Color(0xffB9D8FC) : null,
                        border: Border.all(
                          color: isSelected
                              ? AppColors.neutrals
                              : Color(0xff9CA3AF),
                        ),
                      ),
                      child: Text(switch (statsDay) {
                        .last30Days => 'Last 30 Days',
                        .last7Days => 'Last 7 Days',
                        .yesterday => "Yesterday",
                        .today => "Today",
                      }, style: AppText.smallText),
                    ),
                  );
                },
                separatorBuilder: (context, index) => Gap(10),
                itemCount: StatsDay.values.length,
              ),
            ),
            Gap(16),

            if (coachStats != null)
              GridView.count(
                shrinkWrap: true,
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisExtent: 136,
                // childAspectRatio: 169 / 136,
                mainAxisSpacing: 12,
                padding: .symmetric(horizontal: 20),
                physics: NeverScrollableScrollPhysics(),
                children: [
                  StatsCard(
                    icon: SvgPicture.asset('assets/svgs/users-alt.svg'),
                    title: "Total Clients",
                    percentGrowth: "+${coachStats.clients} growth",
                    value: "${coachStats.totalSubs}",
                  ),
                  StatsCard(
                    icon: SvgPicture.asset('assets/svgs/chats-stats.svg'),
                    title: "Chats",
                    percentGrowth: "+${coachStats.chats} growth",
                    value: "${coachStats.totalChats}",
                  ),
                  StatsCard(
                    icon: SvgPicture.asset(
                      'assets/svgs/call-stats.svg',
                      height: 16,
                    ),
                    title: "Audio Calls",
                    percentGrowth: "+${coachStats.audioCalls} growth",
                    value: "${coachStats.totalAudioCalls}",
                  ),
                  StatsCard(
                    icon: SvgPicture.asset('assets/svgs/video-stats.svg'),
                    title: "Video Calls",
                    percentGrowth: "+${coachStats.vidoeCalls} growth",
                    value: "${coachStats.totalVideoCalls}",
                  ),
                ],
              ),
          ],
        );
      },
    );
  }
}
