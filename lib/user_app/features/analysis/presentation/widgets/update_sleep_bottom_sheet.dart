import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/user_app/features/analysis/bloc/analysis_screen_bloc/analysis_screen_bloc.dart';
import 'package:muta_app/user_app/features/analysis/bloc/log_sleep_hours_bloc/log_sleep_hours_bloc.dart';
import 'package:muta_app/user_app/features/analysis/bloc/log_sleep_hours_bloc/log_sleep_hours_bloc_state.dart';
import 'package:muta_app/shared_features/onboarding/presentation/screens/widgets/fitness_info_text_field.dart';
import 'package:muta_app/locator.dart';

class UpdateSleepBottomSheet extends StatefulWidget {
  const UpdateSleepBottomSheet({super.key});

  @override
  State<UpdateSleepBottomSheet> createState() => _UpdateSleepBottomSheetState();
}

class _UpdateSleepBottomSheetState extends State<UpdateSleepBottomSheet> {
  late final TextEditingController sleepHourController;

  @override
  void initState() {
    super.initState();
    sleepHourController = TextEditingController();
  }

  @override
  void dispose() {
    sleepHourController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LogSleepHoursBloc(analysisRepository: sl()),
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(17),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Visibility.maintain(
                      visible: false,
                      child: Icon(Icons.close),
                    ),
                    Text('Update Sleep', style: AppText.bodyLarge),
                    InkWell(
                      onTap: () {
                        context.pop();
                      },
                      child: Icon(Icons.close),
                    ),
                  ],
                ),
              ),
              Divider(height: 19 + 19, color: AppColors.neutrals),
              Gap(42 - 19),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FitnessInfoTextField(
                      controller: sleepHourController,
                      hintText: 'Last Night(hours)',
                      title: 'Last Night(hours)',
                      isOptional: false,
                      keyboardType: TextInputType.numberWithOptions(),
                    ),
                    Gap(33),
                    BlocBuilder<LogSleepHoursBloc, LogSleepHoursBlocState>(
                      builder: (context, state) {
                        return AppPrimaryButton(
                          showLoading: state.status == StateStatus.loading,
                          child: Text('Update', style: AppText.buttonText),
                          onTap: () {
                            try {
                              final sleepHours = int.parse(
                                sleepHourController.text,
                              );
                              context.read<LogSleepHoursBloc>().logSleepHours(
                                hours: sleepHours,
                                onSuccess: () {
                                  if (context.mounted) {
                                    context
                                        .read<AnalysisScreenBloc>()
                                        .loadSleepData();
                                    context.pop();
                                  }
                                },
                              );
                            } catch (e) {
                              debugPrint(e.toString());
                            }
                          },
                        );
                      },
                    ),
                    Gap(17),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
