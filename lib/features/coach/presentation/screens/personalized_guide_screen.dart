import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_plans_screen.dart';

class PersonalizedGuideScreen extends StatefulWidget {
  const PersonalizedGuideScreen({super.key});

  @override
  State<PersonalizedGuideScreen> createState() =>
      _PersonalizedGuideScreenState();
}

class _PersonalizedGuideScreenState extends State<PersonalizedGuideScreen> {
  ValueNotifier<bool> inTypingMode = ValueNotifier(false);

  @override
  void dispose() {
    inTypingMode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Create Personalized Guide"),
        leadingWidth: 40,
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Gap(16),
                  Text(
                    "Create personalized workout & diet plans for chinedu to help him reach his fitness goals faster",
                    textAlign: TextAlign.center,
                    style: AppText.smallText.copyWith(
                      color: AppColors.neutrals,
                    ),
                  ),
                  Gap(17),
                  PlansButton(onTapDietPlans: () {}, onTapWorkoutPlans: () {}),
                  Divider(height: 40, color: Color(0xffD1D5DB)),
                  Text("General Suggestions & Advice", style: AppText.bodyBase),
                  Gap(11),
                  Expanded(
                    child: ListView.separated(
                      itemCount: 10,
                      separatorBuilder: (context, index) => Gap(16),
                      itemBuilder: (context, index) {
                        return Container(
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Color(0xffE7F2FE),
                            borderRadius: BorderRadius.circular(7),
                            border: Border.all(color: Color(0xffD1D5DB)),
                          ),
                          child: Column(
                            children: [
                              Text(
                                "Aim for about 1 g of protein per pound of body weight each day (e.g., 150 g if you weigh 150 lb). It keeps muscle repair on point and helps you feel full longer.",
                                style: AppText.bodyBase.copyWith(
                                  color: AppColors.neutrals,
                                ),
                              ),
                              Divider(height: 28),
                              Row(
                                children: [
                                  Text("12:35 PM | Fri, Nov 29"),
                                  // Row(children: [Text("Edit")]),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            right: 20,
            left: 20,
            bottom: 16,
            child: SafeArea(
              child: ValueListenableBuilder(
                valueListenable: inTypingMode,
                builder: (context, value, child) {
                  return AnimatedSwitcher(
                    duration: Durations.medium4,
                    switchInCurve: Curves.easeInOut,
                    switchOutCurve: Curves.easeInOutBack,
                    child: value
                        ? GuidanceTextBox(
                            onCancel: () => inTypingMode.value = false,
                          )
                        : GuidanceTextEdit(
                            onTap: () {
                              inTypingMode.value = true;
                            },
                          ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class EmptySuggestionsSection extends StatelessWidget {
  const EmptySuggestionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Spacer(flex: 115),
        Align(
          child: SizedBox(
            width: 269,
            child: Column(
              children: [
                SvgPicture.asset("assets/svgs/iconoir_suggestion.svg"),
                Gap(23),
                Text(
                  "You haven’t written any suggestion or advice yet",
                  textAlign: TextAlign.center,
                  style: AppText.bodyBase.copyWith(color: Color(0xff9CA3AF)),
                ),
              ],
            ),
          ),
        ),
        Spacer(flex: 249),
      ],
    );
  }
}

class GuidanceTextEdit extends StatelessWidget {
  final VoidCallback onTap;
  const GuidanceTextEdit({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Spacer(),
        InkWell(
          onTap: onTap,
          customBorder: CircleBorder(),
          child: Container(
            height: 41,
            width: 41,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryColor,
            ),
            child: Center(child: SvgPicture.asset('assets/svgs/pencil-1.svg')),
          ),
        ),
      ],
    );
  }
}

class GuidanceTextBox extends StatelessWidget {
  final VoidCallback onCancel;
  const GuidanceTextBox({super.key, required this.onCancel});

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        spacing: 10,
        children: [
          Expanded(
            child: TextField(
              style: AppText.smallText,
              minLines: 4,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Start writing...",
                hintStyle: AppText.smallText.copyWith(color: Color(0xffC7C7C7)),
                filled: true,
                fillColor: Color(0xffF2F7FE),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: BorderSide(width: .8, color: Color(0xffC7C7C7)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: BorderSide(width: .8, color: Color(0xffC7C7C7)),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: onCancel,
                  customBorder: CircleBorder(),
                  child: Container(
                    height: 41,
                    width: 41,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xffD0E5FD),
                    ),
                    child: Center(child: Icon(Icons.close, size: 18)),
                  ),
                ),

                Container(
                  height: 41,
                  width: 41,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primaryColor,
                  ),
                  child: Center(
                    child: SvgPicture.asset('assets/svgs/send.svg'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PlansButton extends StatelessWidget {
  final VoidCallback onTapWorkoutPlans;
  final VoidCallback onTapDietPlans;

  const PlansButton({
    super.key,
    required this.onTapWorkoutPlans,
    required this.onTapDietPlans,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 14,
      children: [
        Expanded(
          child: InkWell(
            borderRadius: BorderRadius.circular(7),
            onTap: onTapWorkoutPlans,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 36, vertical: 9),
              decoration: BoxDecoration(
                color: Color(0xffE5E7F3),
                borderRadius: BorderRadius.circular(7),
                border: Border.all(color: Color(0xffD1D5DB)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 5,
                children: [
                  Flexible(
                    child: FittedBox(
                      child: Text(
                        "Workout Plans",
                        style: AppText.smallText.copyWith(
                          color: AppColors.brandBlack,
                        ),
                      ),
                    ),
                  ),
                  Icon(Icons.add, size: 14),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: InkWell(
            onTap: onTapDietPlans,
            borderRadius: BorderRadius.circular(7),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 36, vertical: 9),
              decoration: BoxDecoration(
                color: Color(0xffE5E7F3),
                border: Border.all(color: Color(0xffD1D5DB)),
                borderRadius: BorderRadius.circular(7),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 5,
                children: [
                  Flexible(
                    child: FittedBox(
                      child: Text(
                        "Diet Plans",
                        style: AppText.smallText.copyWith(
                          color: AppColors.brandBlack,
                        ),
                      ),
                    ),
                  ),
                  Icon(Icons.add, size: 14),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
