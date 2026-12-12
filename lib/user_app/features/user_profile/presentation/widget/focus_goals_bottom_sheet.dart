import 'package:flutter/material.dart';
import 'package:muta_app/core/utils/goal_options.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';

class FocusGoalsBottomSheet extends StatefulWidget {
  final List<String> initialFitnessGoals;
  const FocusGoalsBottomSheet({super.key, required this.initialFitnessGoals});

  @override
  State<FocusGoalsBottomSheet> createState() => _FocusGoalsBottomSheetState();
}

class _FocusGoalsBottomSheetState extends State<FocusGoalsBottomSheet> {
  late final List<String> purposes = goalOptionsWith(
    widget.initialFitnessGoals,
  );
  late List<String> selectedFitnessGoals = [];

  @override
  void initState() {
    super.initState();
    // A growable copy: the profile's list is unmodifiable, so `add` threw and
    // tapping a goal did nothing ("can't add my goals after onboarding").
    selectedFitnessGoals = normalizeGoals(widget.initialFitnessGoals);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 25, vertical: 24),

      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: InkWell(
              onTap: () {
                context.pop(null);
              },
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: Icon(Icons.close),
              ),
            ),
          ),
          Gap(16),
          Text("What's your main goal?", style: AppText.bodyLarge),
          Gap(12),
          Text(
            'Choose the area(s) you want to focus on first. Select all that apply.',
            style: AppText.smallText,
            textAlign: TextAlign.center,
          ),
          Gap(47),
          Wrap(
            spacing: 10,
            runSpacing: 0,
            children: purposes.map((purpose) {
              return FilterChip(
                onSelected: (value) {
                  setState(() {
                    if (value) {
                      selectedFitnessGoals.add(purpose);
                    } else {
                      selectedFitnessGoals.remove(purpose);
                    }
                  });
                },

                checkmarkColor: Colors.white,
                label: Text(
                  purpose,
                  style: AppText.tinyText.copyWith(
                    color: selectedFitnessGoals.contains(purpose)
                        ? Colors.white
                        : Color(0xff4B5563),
                  ),
                ),

                backgroundColor: Color(0xffE7F2FE),
                selectedColor: AppColors.primaryColor,
                side: BorderSide.none,
                selected: selectedFitnessGoals.contains(purpose),
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              );
            }).toList(),
          ),
          Gap(55),
          AppPrimaryButton(
            child: Text('Save', style: AppText.buttonText),
            onTap: () {
              context.pop(selectedFitnessGoals);
            },
          ),
          Gap(24),
        ],
      ),
    );
  }
}
