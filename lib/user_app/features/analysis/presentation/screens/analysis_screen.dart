import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';

import 'package:muta_app/user_app/features/analysis/bloc/analysis_screen_bloc/analysis_screen_bloc.dart';
import 'package:muta_app/user_app/features/analysis/bloc/analysis_screen_bloc/analysis_screen_bloc_state.dart';
import 'package:muta_app/user_app/features/analysis/bloc/weight_trend_bloc/weight_trend_bloc.dart';
import 'package:muta_app/user_app/features/analysis/bloc/weight_trend_bloc/weight_trend_bloc_event.dart';

import 'package:muta_app/user_app/features/analysis/presentation/widgets/bmi_info_widget.dart';
import 'package:muta_app/user_app/features/analysis/presentation/widgets/completed_plan_info_widget.dart';

import 'package:muta_app/user_app/features/analysis/presentation/widgets/sleep_log_info_widget.dart';

import 'package:muta_app/user_app/features/analysis/presentation/widgets/water_intake_info_widget.dart';
import 'package:muta_app/user_app/features/analysis/presentation/widgets/weight_chart.dart';

class AnalysisScreen extends StatefulWidget {
  final String? userId;
  final String? userName;
  const AnalysisScreen({super.key, this.userId, this.userName});

  @override
  State<AnalysisScreen> createState() => _AnalysisScreenState();
}

class _AnalysisScreenState extends State<AnalysisScreen> {
  late final AnalysisScreenBloc analysisScreenBloc;
  late final WeightTrendBloc weightTrendBloc;
  @override
  void initState() {
    super.initState();
    weightTrendBloc = context.read<WeightTrendBloc>();
    analysisScreenBloc = context.read<AnalysisScreenBloc>();

    analysisScreenBloc.loadAnalysisData(userId: widget.userId);
    weightTrendBloc.add(
      FetchWeightTrendEvent(range: .oneWeek, userId: widget.userId),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.userId != null
              ? "${widget.userName}'s progress data"
              : 'Analysis',
        ),
      ),
      body: BlocBuilder<AnalysisScreenBloc, AnalysisScreenBlocState>(
        builder: (context, state) {
          if (state.stateStatus == StateStatus.loading) {
            return Center(
              child: SpinKitFadingCircle(
                color: AppColors.primaryColor,
                size: 20,
              ),
            );
          }

          if (state.stateStatus == StateStatus.success) {
            return SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    WeightTrendChart(),
                    Gap(26),
                    Row(
                      children: [
                        Text(
                          'Body Mass Index (BMI)',
                          style: AppText.smallText.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Tooltip(
                          triggerMode: TooltipTriggerMode.tap,
                          margin: EdgeInsets.symmetric(horizontal: 50),
                          verticalOffset: 30,
                          preferBelow: true,
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          waitDuration: Duration(milliseconds: 3500),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(7),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xff777777).withValues(alpha: .25),
                                blurRadius: 4,
                                spreadRadius: 0,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          textStyle: AppText.tinyText.copyWith(
                            color: Color(0xff4b5563),
                            fontFamily: 'AlbertSans',
                          ),

                          message:
                              'Body mass index (BMI) is a measure of body fat based on height and weight that applies to adult men and women.',
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Icon(
                              Icons.info_outline,
                              color: Color(0xff777777),
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Gap(8),
                    if (state.bmiData.data != null)
                      BmiInfoWidget(
                        bmiData: state.bmiData.data!,
                        username: widget.userName,
                      ),
                    Gap(26),
                    if (state.sleepData.data != null) ...[
                      Text(
                        'Sleep',
                        style: AppText.smallText.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Gap(8),
                      SleepHoursInfoWidget(
                        sleepLogs: state.sleepData.data!,
                        canChangeSleepLog: widget.userId == null,
                      ),
                    ],

                    Gap(26),
                    if (state.waterIntake.status == StateStatus.success) ...[
                      Text(
                        'Daily Water Intake',
                        style: AppText.smallText.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Gap(8),
                      WaterIntakeInfoWidget(
                        waterIntake: state.waterIntake.data?.toDouble(),
                        canChangeWaterIntake: widget.userId == null,
                      ),
                      Gap(26),
                    ],
                    Text(
                      'Plans Completed',
                      style: AppText.smallText.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Gap(8),
                    if (state.completedPlans.data != null)
                      CompletedPlanInfoWidget(
                        completedPlans: state.completedPlans.data!,
                      ),
                    Gap(26),
                  ],
                ),
              ),
            );
          }

          if (state.stateStatus == StateStatus.error) {
            return Center(
              child: Text(
                'An error occurred. Please try again later.',
                style: AppText.bodyBase.copyWith(color: Colors.red),
              ),
            );
          }

          return Center(
            child: Text('No data available', style: AppText.bodyBase),
          );
        },
      ),
    );
  }
}
