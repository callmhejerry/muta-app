import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/user_app/features/analysis/bloc/analysis_screen_bloc/analysis_screen_bloc.dart';
import 'package:muta_app/user_app/features/analysis/bloc/log_water_intake_bloc/log_water_intake_bloc.dart';
import 'package:muta_app/user_app/features/analysis/bloc/log_water_intake_bloc/log_water_intake_bloc_state.dart';
import 'package:muta_app/shared_features/onboarding/presentation/screens/widgets/fitness_info_text_field.dart';
import 'package:muta_app/locator.dart';

class UpdateWaterIntakeBottomSheet extends StatefulWidget {
  const UpdateWaterIntakeBottomSheet({super.key});

  @override
  State<UpdateWaterIntakeBottomSheet> createState() =>
      _UpdateWaterIntakeBottomSheetState();
}

class _UpdateWaterIntakeBottomSheetState
    extends State<UpdateWaterIntakeBottomSheet> {
  late final TextEditingController waterConsuptionController;

  @override
  void initState() {
    super.initState();
    waterConsuptionController = TextEditingController();
  }

  @override
  void dispose() {
    waterConsuptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LogWaterIntakeBloc(analysisRepository: sl()),
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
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
                    Text('Update Water Intake', style: AppText.bodyLarge),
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
                      controller: waterConsuptionController,
                      hintText: 'Water consumption (litres)',
                      keyboardType: TextInputType.numberWithOptions(),
                      title: 'Water consumption (litres)',
                      isOptional: false,
                    ),
                    Gap(33),
                    BlocBuilder<LogWaterIntakeBloc, LogWaterIntakeBlocState>(
                      builder: (context, state) {
                        return AppPrimaryButton(
                          showLoading: state.status == StateStatus.loading,
                          child: Text('Update', style: AppText.buttonText),
                          onTap: () {
                            try {
                              final liters = int.parse(
                                waterConsuptionController.text,
                              );
                              context.read<LogWaterIntakeBloc>().logWaterIntake(
                                amount: liters,
                                onSuccess: () {
                                  if (context.mounted) {
                                    context
                                        .read<AnalysisScreenBloc>()
                                        .loadWaterIntake();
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
