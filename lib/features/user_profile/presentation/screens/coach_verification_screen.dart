import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/app_text_field.dart';
import 'package:muta_app/features/user_profile/presentation/widget/upload_box_widget.dart';
import 'package:muta_app/features/user_profile/presentation/widget/why_get_verified_bottom_sheet.dart';

class CoachVerificationScreen extends StatefulWidget {
  static const name = 'coach-verification-screen';
  static const path = 'coach/verification';
  const CoachVerificationScreen({super.key});

  @override
  State<CoachVerificationScreen> createState() =>
      _CoachVerificationScreenState();
}

class _CoachVerificationScreenState extends State<CoachVerificationScreen> {
  bool hasAcceptedTerms = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Coach Verification'),
        actions: [
          IconButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                builder: (context) {
                  return WhyGetVerifiedBottomSheet();
                },
              );
            },
            icon: Icon(Icons.info_outline),
          ),
          Gap(10),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(35),
            Center(
              child: Text(
                'Apply for Verification Badge',
                style: AppText.bodyLarge.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            Gap(12),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 35 - 20),
                child: Text(
                  'Stand out with a verified badge and build trust with new clients.',
                  textAlign: TextAlign.center,
                  style: AppText.smallText,
                ),
              ),
            ),
            Gap(35),
            AppTextField(
              hintText: "Chinedu Jeremiah",
              title: Text('Full Name'),
            ),
            Gap(20),
            Text('Upload a Valid ID (Government-issued)'),
            Gap(7),
            UploadBox(title: 'Upload file (PNG, JPG)'),
            Gap(20),
            Text('Upload coaching certification'),
            Gap(7),
            UploadBox(title: 'Attach certificate'),
            Gap(7),
            Text(
              'Upload any document related to coaching experience (e.g., ACE, NASM, ISSA, etc.)',
              style: AppText.tinyText.copyWith(
                fontStyle: FontStyle.italic,
                color: AppColors.neutrals,
              ),
            ),
            Gap(20),
            AppTextField(hintText: "5", title: Text('Years of Experience')),
            Gap(29),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                RadioGroup(
                  groupValue: hasAcceptedTerms,
                  onChanged: (value) {
                    setState(() {
                      hasAcceptedTerms = value ?? false;
                    });
                  },
                  child: Radio(
                    activeColor: AppColors.primaryColor,
                    value: true,
                    visualDensity: VisualDensity.compact,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    toggleable: true,
                  ),
                ),
                Expanded(
                  child: Text(
                    'I confirm that the information provided is accurate and may be used for verification purposes.',
                    style: AppText.smallText,
                  ),
                ),
              ],
            ),
            Gap(48),
            AppPrimaryButton(
              onTap: () {},
              child: Text("Submit Application", style: AppText.buttonText),
            ),
            Gap(20),
            Text(
              'Our team will review your application within 48–72 hours. You’ll be notified once approved.',
              textAlign: TextAlign.center,
              style: AppText.tinyText.copyWith(
                fontStyle: FontStyle.italic,
                color: AppColors.neutrals,
              ),
            ),
            Gap(20),
          ],
        ),
      ),
    );
  }
}
