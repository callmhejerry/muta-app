import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';

class WorkoutDetailBottomSheetBottomButton extends StatelessWidget {
  final void Function()? onPrev;
  final void Function()? onNext;
  final int currentIndex;
  final int totalIndex;

  const WorkoutDetailBottomSheetBottomButton({
    super.key,
    required this.onNext,
    required this.onPrev,
    required this.currentIndex,
    required this.totalIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Row(
          spacing: 15,
          children: [
            InkWell(
              onTap: onPrev,
              child: Icon(
                Icons.arrow_back_ios,
                color: currentIndex > 0 ? Colors.black : Colors.grey,
              ),
            ),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '${currentIndex + 1}',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
                  ),
                  TextSpan(
                    text: '/$totalIndex',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),

            InkWell(
              onTap: onNext,
              child: Icon(
                Icons.arrow_forward_ios,
                color: onNext != null ? Colors.black : Colors.grey,
              ),
            ),
          ],
        ),
        Gap(35),
        Expanded(
          child: AppPrimaryButton(
            child: Text('Close', style: AppText.buttonText),
            onTap: () {
              context.pop();
            },
          ),
        ),
      ],
    );
  }
}
