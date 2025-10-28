import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/app_text_field.dart';
import 'package:muta_app/features/user_profile/presentation/widget/upload_box_widget.dart';
import 'package:muta_app/features/user_profile/presentation/widget/why_get_verified_bottom_sheet.dart';

class CoachVerificationScreen extends StatefulWidget {
  static const name = 'coach-verification-screen';
  static const path = 'coach-verification-screen';
  const CoachVerificationScreen({super.key});

  @override
  State<CoachVerificationScreen> createState() =>
      _CoachVerificationScreenState();
}

class _CoachVerificationScreenState extends State<CoachVerificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actionsPadding: EdgeInsets.symmetric(horizontal: 10),
        title: Text("Coach Verification"),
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
        ],
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsetsGeometry.all(35),
                child: Column(
                  spacing: 12,
                  children: [
                    Text(
                      "Apply for Verification Badge",
                      textAlign: TextAlign.center,
                      style: AppText.bodyLarge,
                    ),
                    Text(
                      'Stand out with a verified badge and build trust with new clients.',
                      textAlign: TextAlign.center,
                      style: AppText.smallText,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppTextField(
                      hintText: "Chinedu Jeremiah",
                      title: Text("Full name", style: AppText.smallText),
                    ),
                    Gap(20),

                    Text(
                      'Upload a Valid ID (Government-issued)',
                      style: AppText.smallText,
                    ),
                    Gap(7),
                    UploadBox(title: "Upload file (PNG, JPG)", file: null),
                    Gap(20),
                    Text(
                      'Upload Coaching Certification',
                      style: AppText.smallText,
                    ),
                    Gap(7),
                    UploadBox(title: "Attach Certificate", file: null),
                    Gap(7),
                    Text(
                      'Upload any document related to coaching experience (e.g., ACE, NASM, ISSA, etc.)',
                      style: AppText.tinyText.copyWith(
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    Gap(20),
                    AppTextField(
                      hintText: "5",
                      keyboardType: TextInputType.number,
                      title: Text(
                        "Years of Experience",
                        style: AppText.smallText,
                      ),
                    ),
                    Gap(29),
                    Row(
                      spacing: 8,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Radio.adaptive(
                          value: true,
                          visualDensity: VisualDensity.compact,
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                        ),
                        Expanded(
                          child: Text(
                            "I confirm that the information provided is accurate and may be used for verification purposes.",
                            style: AppText.smallText,
                          ),
                        ),
                      ],
                    ),
                    Gap(48),
                    AppPrimaryButton(
                      onTap: () {},
                      child: Text(
                        "Submit Application",
                        style: AppText.buttonText,
                      ),
                    ),
                    Gap(20),
                    Text(
                      'Our team will review your application within 48–72 hours. You’ll be notified once approved.',
                      textAlign: TextAlign.center,
                      style: AppText.tinyText.copyWith(
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    Gap(20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
