import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';

class WhyGetVerifiedBottomSheet extends StatelessWidget {
  const WhyGetVerifiedBottomSheet({super.key});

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
              Text('Why Get Verified?', style: AppText.bodyLarge),
              InkWell(
                onTap: () {
                  context.pop();
                },
                child: Icon(Icons.close),
              ),
            ],
          ),
        ),
        Gap(25),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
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
                        children: [
                          Icon(Icons.check, color: AppColors.accent),
                          Expanded(child: Text(t, style: AppText.smallText)),
                        ],
                      ),
                    )
                    .toList(),
          ),
        ),
        Gap(MediaQuery.paddingOf(context).bottom),
      ],
    );
  }
}
