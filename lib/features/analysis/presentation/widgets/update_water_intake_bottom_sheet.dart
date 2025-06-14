import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/onboarding/screens/widgets/fitness_info_text_field.dart';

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
    return Column(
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
                hintText: '',
                title: 'Water consumption (litres)',
                isOptional: false,
              ),
              Gap(33),
              AppPrimaryButton(
                child: Text('Update', style: AppText.buttonText),
                onTap: () {},
              ),
              Gap(17),
            ],
          ),
        ),
      ],
    );
  }
}
