import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/analysis/presentation/widgets/multi_color_bmi_graph_widget.dart';
import 'package:muta_app/features/analysis/presentation/widgets/update_bmi_bottom_sheet.dart';

class BmiInfoWidget extends StatelessWidget {
  const BmiInfoWidget({super.key});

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
              Text(
                'Your BMI is',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: AppColors.neutrals,
                  height: 1.6,
                ),
              ),
              Text(
                '19.5',
                style: TextStyle(
                  fontSize: 41,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryColor,
                  height: 1.5,
                ),
              ),
              Text(
                'kg/m²',
                style: AppText.smallText.copyWith(fontWeight: FontWeight.w600),
              ),
              Gap(29),
              MultiColoredBMIGraph(),
              Gap(21),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'Your Body Mass is ',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    TextSpan(
                      text: 'Normal',
                      style: TextStyle(
                        color: Color(0xff00B08B),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Gap(41),
              Row(
                spacing: 40,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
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
                        '75 kg',
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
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
                        '- 5 kg',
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
                      return UpdateBmiBottomSheet();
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
          ),
        ),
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
                  return BmiTipsBottomSheet();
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
  const BmiTipsBottomSheet({super.key});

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
      builder:
          (context) => Column(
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
                      style: AppText.bodyBase.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Gap(9),
                    Text(
                      '1. Eat more whole, minimally processed foods like fruits, vegetables, lean proteins, and whole grains. They’re more filling and nutrient-dense.',
                      style: AppText.bodyBase.copyWith(
                        color: AppColors.neutrals,
                      ),
                    ),
                    Gap(16),
                    Text(
                      '2. Even healthy foods can contribute to weight gain if portions are too large. Use your hand or a food scale as a guide.',
                      style: AppText.bodyBase.copyWith(
                        color: AppColors.neutrals,
                      ),
                    ),
                    Gap(16),
                    Text(
                      '3. Drinking enough water supports metabolism and helps control hunger. Aim for 2–3L daily depending on your activity level.',
                      style: AppText.bodyBase.copyWith(
                        color: AppColors.neutrals,
                      ),
                    ),
                    Gap(16),
                  ],
                ),
              ),
            ],
          ),
    );
  }
}
