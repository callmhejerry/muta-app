import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/user_app/features/home/presentation/section/performance_line_chart.dart';

import '../../../../../features/coach/bloc/coach_performance_bloc/coach_performance_bloc.dart';
import '../../../../../features/coach/bloc/coach_performance_bloc/coach_performance_bloc_state.dart';
import 'coach_stats_section.dart';

class CoachHomeView extends StatelessWidget {
  const CoachHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          CoachStatsSection(),
          Gap(16),
          BlocBuilder<CoachPerformanceBloc, CoachPerformanceBlocState>(
            builder: (context, state) {
              if (state.stateStatus == .success) {
                return Padding(
                  padding: .only(left: 20, bottom: 20, right: 20),
                  child: PerformanceLineChart(
                    lastWeek: state.lastWeekPerformance,
                    thisWeeek: state.thisWeekPerformance,
                  ),
                );
              }

              return SizedBox();
            },
          ),
        ],
      ),
    );
  }
}
