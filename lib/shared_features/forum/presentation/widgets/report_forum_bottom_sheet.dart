import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';

class ReportForumBottomSheet extends StatefulWidget {
  const ReportForumBottomSheet({super.key});

  @override
  State<ReportForumBottomSheet> createState() => _ReportForumBottomSheetState();
}

class _ReportForumBottomSheetState extends State<ReportForumBottomSheet>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return BottomSheet(
      onClosing: () {},
      backgroundColor: Colors.white,
      animationController: BottomSheet.createAnimationController(this),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(45),
          topRight: Radius.circular(45),
        ),
      ),
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 17.0,
                horizontal: 30,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      context.pop();
                    },
                    child: Icon(Icons.arrow_back, color: Colors.black),
                  ),
                  Text('Report This Forum', style: AppText.bodyLarge),
                  InkWell(
                    onTap: () {
                      context.pop();
                    },
                    child: Icon(Icons.close, color: Colors.black),
                  ),
                ],
              ),
            ),
            Divider(color: Color(0xffD1D5DB), height: 0),
            Gap(27),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "What's the issue with this forum?",
                    style: AppText.bodyBase.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    "Help us keep Muta Fit safe and supportive.",
                    style: AppText.smallText.copyWith(
                      color: AppColors.neutrals,
                    ),
                  ),
                ],
              ),
            ),
            Gap(27),
            InkWell(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                child: Text(
                  '🚫  Harassment or Threats',
                  style: AppText.bodyBase,
                ),
              ),
            ),
            Divider(color: Color(0xffD1D5DB), height: 0),
            InkWell(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                child: Text(
                  '❗ Hate Speech or Discrimination',
                  style: AppText.bodyBase,
                ),
              ),
            ),
            Divider(color: Color(0xffD1D5DB), height: 0),
            InkWell(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                child: Text(
                  '📢 Spam or Irrelevant Content',
                  style: AppText.bodyBase,
                ),
              ),
            ),
            Divider(color: Color(0xffD1D5DB), height: 0),
            InkWell(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                child: Text(
                  '💬 Inappropriate Language or Behavior',
                  style: AppText.bodyBase,
                ),
              ),
            ),
            Divider(color: Color(0xffD1D5DB), height: 0),
            InkWell(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                child: Text(
                  '⚠️ Misinformation or Harmful Advice',
                  style: AppText.bodyBase,
                ),
              ),
            ),
            Divider(color: Color(0xffD1D5DB), height: 0),
            InkWell(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                child: Text(
                  '🔞 Sexual or Violent Content',
                  style: AppText.bodyBase,
                ),
              ),
            ),
            Divider(color: Color(0xffD1D5DB), height: 0),
            InkWell(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  useSafeArea: true,
                  builder: (context) {
                    return OtherReportBottomSheet();
                  },
                );
              },
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                child: Text(
                  '🛑 Other (please specify)',
                  style: AppText.bodyBase,
                ),
              ),
            ),
            Divider(color: Color(0xffD1D5DB), height: 0),
            Gap(20),
          ],
        );
      },
    );
  }
}

class OtherReportBottomSheet extends StatefulWidget {
  const OtherReportBottomSheet({super.key});

  @override
  State<OtherReportBottomSheet> createState() => _OtherReportBottomSheetState();
}

class _OtherReportBottomSheetState extends State<OtherReportBottomSheet>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return BottomSheet(
      onClosing: () {},
      backgroundColor: Colors.white,
      animationController: BottomSheet.createAnimationController(this),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(45),
          topRight: Radius.circular(45),
        ),
      ),
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 17.0,
                horizontal: 30,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      context.pop();
                    },
                    child: Icon(Icons.arrow_back, color: Colors.black),
                  ),
                  Text('🛑 Other (please specify)', style: AppText.bodyLarge),
                  InkWell(
                    onTap: () {
                      context.pop();
                    },
                    child: Icon(Icons.close, color: Colors.black),
                  ),
                ],
              ),
            ),
            Divider(color: Color(0xffD1D5DB), height: 0),
            Gap(27),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Please give us more detail on this report",
                    style: AppText.bodyBase.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    "Help us keep Muta Fit safe and supportive. Your report is anonymous. Our moderation team will review the forum and take appropriate action.",
                    style: AppText.smallText.copyWith(
                      color: AppColors.neutrals,
                    ),
                  ),
                ],
              ),
            ),
            Gap(22),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: TextField(
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 16,
                  ),
                  hintText: 'Describe the issue in more detail...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                    borderSide: BorderSide(color: Color(0xff9CA3AF)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                    borderSide: BorderSide(color: Color(0xff9CA3AF)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                    borderSide: BorderSide(color: AppColors.primaryColor),
                  ),
                  hintStyle: AppText.smallText.copyWith(
                    color: Color(0xffD1D5DB),
                  ),
                ),
              ),
            ),
            Gap(29),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: AppPrimaryButton(
                child: Text('Submit Report', style: AppText.buttonText),
                onTap: () {},
              ),
            ),
            Gap(24),
          ],
        );
      },
    );
  }
}
