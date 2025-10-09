import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';

class SpecialtyBottomSheet extends StatefulWidget {
  final List<String> initialSpecialty;
  const SpecialtyBottomSheet({super.key, required this.initialSpecialty});

  @override
  State<SpecialtyBottomSheet> createState() => _SpecialtyBottomSheetState();
}

class _SpecialtyBottomSheetState extends State<SpecialtyBottomSheet> {
  final List<String> purposes = [
    'Weight gain',
    'Weight loss',
    'Improve physical health',
    'Improve physique',
    'Reducing stress',
    'Improving mood',
    'Sleep tracking',
    'Progress tracking',
    'Workout consistency',
    'Nutrition planning',
    'Increasing motivation',
    'Accountability',
  ];
  late List<String> selectedSpecialty = [];

  @override
  void initState() {
    super.initState();
    selectedSpecialty = widget.initialSpecialty;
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
          Text("What’s your specialty?", style: AppText.bodyLarge),
          Gap(12),
          Text(
            'Choose your coaching specialties so we can match you with the right clients. Select all that apply.',
            style: AppText.smallText,
            textAlign: TextAlign.center,
          ),
          Gap(47),
          Wrap(
            spacing: 10,
            runSpacing: 0,
            children:
                purposes.map((purpose) {
                  return FilterChip(
                    onSelected: (value) {
                      setState(() {
                        if (value) {
                          selectedSpecialty.add(purpose);
                        } else {
                          selectedSpecialty.remove(purpose);
                        }
                      });
                    },

                    checkmarkColor: Colors.white,
                    label: Text(
                      purpose,
                      style: AppText.tinyText.copyWith(
                        color:
                            selectedSpecialty.contains(purpose)
                                ? Colors.white
                                : Color(0xff4B5563),
                      ),
                    ),

                    backgroundColor: Color(0xffE7F2FE),
                    selectedColor: AppColors.primaryColor,
                    side: BorderSide.none,
                    selected: selectedSpecialty.contains(purpose),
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
              context.pop(selectedSpecialty);
            },
          ),
          Gap(24),
        ],
      ),
    );
  }
}
