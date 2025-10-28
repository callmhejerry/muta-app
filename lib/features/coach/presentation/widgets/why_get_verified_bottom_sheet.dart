import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';

class WhyGetVerifiedBottomSheet extends StatelessWidget {
  const WhyGetVerifiedBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(45),
          topRight: Radius.circular(45),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Gap(30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Visibility.maintain(visible: false, child: Icon(Icons.close)),
                  Text("Why Get verified?", style: AppText.bodyLarge),
                  InkWell(
                    child: Icon(Icons.close),
                    onTap: () {
                      context.pop();
                    },
                  ),
                ],
              ),
              Gap(25),
              Column(
                spacing: 16,
                crossAxisAlignment: CrossAxisAlignment.start,
                children:
                    [
                          'Gain a green tick on your profile',
                          "Show you're a qualified and trusted coach",
                          "Improve visibility in the Coach directory",
                          "Clients are more likely to reach out to verified profiles",
                        ]
                        .map(
                          (t) => Row(
                            spacing: 8,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.check,
                                color: AppColors.accent,
                                size: 18,
                              ),
                              Expanded(
                                child: Text(t, style: AppText.smallText),
                              ),
                            ],
                          ),
                        )
                        .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
