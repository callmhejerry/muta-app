import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/get_bmi_pointer_position.dart';
import 'package:muta_app/user_app/features/analysis/bloc/analysis_screen_bloc/analysis_screen_bloc.dart';
import 'package:muta_app/user_app/features/analysis/bloc/analysis_screen_bloc/analysis_screen_bloc_state.dart';
import 'package:muta_app/user_app/features/analysis/presentation/widgets/multi_color_bmi_graph_widget.dart';
import 'package:muta_app/user_app/features/analysis/presentation/widgets/update_bmi_bottom_sheet.dart';

class BmiInfoWidget extends StatelessWidget {
  final BMIData bmiData;
  final String? username;

  const BmiInfoWidget({super.key, required this.bmiData, this.username});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          decoration: BoxDecoration(
            color: AppColors.brandWhite,
            borderRadius: BorderRadius.circular(7),
            border: Border.all(color: AppColors.primaryColor30),
          ),
          child: Column(
            children: [
              if (bmiData.curentBMI != null)
                Column(
                  children: [
                    Text(
                      '${username ?? "Your"} BMI is',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: AppColors.neutrals,
                        height: 1.6,
                      ),
                    ),
                    Text(
                      '${bmiData.curentBMI}',
                      style: TextStyle(
                        fontSize: 41,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryColor,
                        height: 1.5,
                      ),
                    ),
                    Text(
                      'kg/m²',
                      style: AppText.smallText.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Gap(29),
                    MultiColoredBMIGraph(bmi: bmiData.curentBMI!.toDouble()),
                    Gap(21),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '${username ?? "Your"} Body Mass is ',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          TextSpan(
                            text: getBMIPointerPosition(
                              bmiData.curentBMI!.toDouble(),
                            ).status,
                            style: TextStyle(
                              color: Color(0xff00B08B),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Gap(41),
                  ],
                ),

              Row(
                spacing: 40,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (bmiData.currentWeight != null)
                    Column(
                      children: [
                        Text(
                          'Current weight',
                          style: AppText.bodyBase.copyWith(
                            fontWeight: FontWeight.w600,
                            height: 1.4,
                          ),
                        ),
                        Text(
                          '${bmiData.currentWeight} kg',
                          style: TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  if (bmiData.weightGoalLoss != null)
                    Column(
                      children: [
                        Text(
                          'Weight lost',
                          style: AppText.bodyBase.copyWith(
                            fontWeight: FontWeight.w600,
                            height: 1.4,
                          ),
                        ),
                        Text(
                          '- ${bmiData.weightGoalLoss} kg',
                          style: TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                            height: 1.5,
                            color: AppColors.error,
                          ),
                        ),
                      ],
                    ),
                ],
              ),

              if (username == null) ...[
                Gap(30),

                InkWell(
                  borderRadius: BorderRadius.circular(36),
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      useRootNavigator: true,
                      useSafeArea: true,
                      backgroundColor: Colors.white,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(45),
                          topRight: Radius.circular(45),
                        ),
                      ),
                      builder: (context) {
                        return BlocProvider<AnalysisScreenBloc>.value(
                          value: context.read<AnalysisScreenBloc>(),
                          child: UpdateBmiBottomSheet(),
                        );
                      },
                    );
                  },
                  child: Container(
                    height: 34,
                    width: 302,
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1.4,
                        color: AppColors.primaryColor,
                      ),
                      borderRadius: BorderRadius.circular(36),
                    ),
                    child: Center(
                      child: Text(
                        'Update Weight and Height',
                        style: AppText.smallText.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        if (username == null)
          Positioned(
            top: 8,
            right: 8,
            child: InkWell(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  useRootNavigator: true,
                  useSafeArea: true,
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(45),
                      topRight: Radius.circular(45),
                    ),
                  ),
                  builder: (context) {
                    return BlocProvider<AnalysisScreenBloc>(
                      create: (context) => context.read<AnalysisScreenBloc>(),
                      child: BmiTipsBottomSheet(
                        tips: bmiData.weightImprovementTips,
                      ),
                    );
                  },
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Icon(
                  Icons.info_outline,
                  color: Color(0xff777777),
                  size: 18,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class BmiTipsBottomSheet extends StatefulWidget {
  final List<String> tips;
  const BmiTipsBottomSheet({super.key, required this.tips});

  @override
  State<BmiTipsBottomSheet> createState() => _BmiTipsBottomSheetState();
}

class _BmiTipsBottomSheetState extends State<BmiTipsBottomSheet>
    with TickerProviderStateMixin {
  late AnimationController bottomSheetAnimation;

  @override
  void initState() {
    super.initState();
    bottomSheetAnimation = BottomSheet.createAnimationController(this);
  }

  @override
  Widget build(BuildContext context) {
    return BottomSheet(
      onClosing: () {},
      animationController: bottomSheetAnimation,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Gap(17),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Visibility.maintain(visible: false, child: Icon(Icons.close)),
                Text('Tips', style: AppText.bodyLarge),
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
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Weight Improvement',
                  style: AppText.bodyBase.copyWith(fontWeight: FontWeight.w600),
                ),
                Gap(9),
                Column(
                  spacing: 16,
                  children: List.generate(widget.tips.length, (index) {
                    return Text(
                      '${index + 1}. ${widget.tips[index]}',
                      style: AppText.bodyBase.copyWith(
                        color: AppColors.neutrals,
                      ),
                    );
                  }),
                ),
                Gap(16),
                Gap(MediaQuery.paddingOf(context).bottom),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
