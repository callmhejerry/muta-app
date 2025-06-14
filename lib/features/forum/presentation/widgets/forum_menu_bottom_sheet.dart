import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/forum/presentation/widgets/forum_members_bottom_sheet.dart';
import 'package:muta_app/features/forum/presentation/widgets/leave_forum_bottom_sheet.dart';
import 'package:muta_app/features/forum/presentation/widgets/report_forum_bottom_sheet.dart';

class ForumMenuBottomSheet extends StatefulWidget {
  const ForumMenuBottomSheet({super.key});

  @override
  State<ForumMenuBottomSheet> createState() => _ForumMenuBottomSheetState();
}

class _ForumMenuBottomSheetState extends State<ForumMenuBottomSheet>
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
                  Visibility(
                    visible: false,
                    maintainAnimation: true,
                    maintainSize: true,
                    maintainState: true,
                    maintainSemantics: true,
                    child: Icon(Icons.close),
                  ),
                  Text('Menu', style: AppText.bodyLarge),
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
            InkWell(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  useSafeArea: true,
                  isScrollControlled: true,
                  builder: (context) {
                    return ForumMembersBottomSheet();
                  },
                );
              },
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                child: Text('View Forum Members', style: AppText.bodyBase),
              ),
            ),
            Divider(color: Color(0xffD1D5DB), height: 0),
            InkWell(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                child: Text('View Forum Info', style: AppText.bodyBase),
              ),
            ),
            Divider(color: Color(0xffD1D5DB), height: 0),
            InkWell(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  useSafeArea: true,
                  isScrollControlled: true,
                  builder: (context) {
                    return ReportForumBottomSheet();
                  },
                );
              },
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                child: Text('Report Forum', style: AppText.bodyBase),
              ),
            ),
            Divider(color: Color(0xffD1D5DB), height: 0),
            InkWell(
              onTap: () {
                context.pop();
                showModalBottomSheet(
                  context: context,
                  useSafeArea: true,
                  isScrollControlled: true,
                  builder: (context) {
                    return LeaveForumBottomSheet();
                  },
                );
              },
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                child: Text('Leave Forum', style: AppText.bodyBase),
              ),
            ),
            // TODO: ONLY SHOW THIS WHEN THE USER IS ALREADY PART OF THE FORUM
            Divider(color: Color(0xffD1D5DB), height: 0),
            InkWell(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                child: Text('Copy Link to Forum', style: AppText.bodyBase),
              ),
            ),
          ],
        );
      },
    );
  }
}
