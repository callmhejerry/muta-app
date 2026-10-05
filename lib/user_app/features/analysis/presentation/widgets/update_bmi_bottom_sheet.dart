import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/convert_feet_inches_to_feet.dart';
import 'package:muta_app/core/utils/height_input_formatter.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/user_app/features/analysis/bloc/analysis_screen_bloc/analysis_screen_bloc.dart';
import 'package:muta_app/user_app/features/analysis/bloc/log_weight_and_height_bloc.dart/log_weight_and_height_bloc.dart';
import 'package:muta_app/user_app/features/analysis/bloc/log_weight_and_height_bloc.dart/log_weight_and_height_state.dart';
import 'package:muta_app/shared_features/onboarding/presentation/screens/widgets/fitness_info_text_field.dart';
import 'package:muta_app/locator.dart';

class UpdateBmiBottomSheet extends StatefulWidget {
  const UpdateBmiBottomSheet({super.key});

  @override
  State<UpdateBmiBottomSheet> createState() => _UpdateBmiBottomSheetState();
}

class _UpdateBmiBottomSheetState extends State<UpdateBmiBottomSheet> {
  late final TextEditingController weightControler;
  late final TextEditingController heightController;

  late final LogWeightAndHeightBloc logWeightAndHeightBloc;

  @override
  void initState() {
    super.initState();
    weightControler = TextEditingController();
    heightController = TextEditingController();
    logWeightAndHeightBloc = LogWeightAndHeightBloc(
      analysisRepository: sl(),
      userRepository: sl(),
    );
  }

  @override
  void dispose() {
    weightControler.dispose();
    heightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: logWeightAndHeightBloc,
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
                    Text('Update Weight and Height', style: AppText.bodyLarge),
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
                      controller: weightControler,

                      title: 'Your weight(kg)',
                      hintText: 'Your weight(kg)',
                      isOptional: false,
                      keyboardType: TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                    ),
                    Gap(16),
                    FitnessInfoTextField(
                      controller: heightController,
                      hintText: 'Your height(ft • in)',
                      title: 'Your height(ft • in)',
                      inputFormatters: [SmartHeightInputFormatter()],
                      isOptional: false,
                    ),
                    Gap(33),
                    BlocBuilder<
                      LogWeightAndHeightBloc,
                      LogWeightAndHeightState
                    >(
                      builder: (context, state) {
                        return AppPrimaryButton(
                          showLoading: state.status == StateStatus.loading,
                          child: Text('Update', style: AppText.buttonText),
                          onTap: () {
                            FocusManager.instance.primaryFocus?.unfocus();
                            try {
                              final weight = weightControler.text.trim().isEmpty
                                  ? null
                                  : double.parse(weightControler.text.trim());
                              final height =
                                  heightController.text.trim().isEmpty
                                  ? null
                                  : feetInchesToFeet(
                                      heightController.text.trim(),
                                    );
                              logWeightAndHeightBloc.logWeightAndHeight(
                                weight: weight,
                                height: height,
                                onSuccess: () {
                                  if (context.mounted) {
                                    context
                                        .read<AnalysisScreenBloc>()
                                        .loadBMIData();
                                    context.pop();
                                  }
                                },
                              );
                            } catch (e, stackTrace) {
                              showErrorMessage(
                                'Invalid value',
                                error: e,
                                stackTrace: stackTrace,
                              );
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
