import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';

class ChatScreenHeader extends StatelessWidget {
  final String name;
  final String? image;
  final bool isVerified;

  const ChatScreenHeader({
    super.key,
    this.name = 'Chinedu Jeremiah',
    this.image,
    this.isVerified = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 17),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .16),
            offset: Offset(0, 0.5),
            blurRadius: 0,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Row(
        children: [
          InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back),
          ),
          Gap(16),
          SizedBox(
            width: MediaQuery.sizeOf(context).width * (156 / 390),
            child: Row(
              spacing: 14,
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundImage: AssetImage('assets/images/coach.png'),
                ),
                Expanded(
                  child: Row(
                    spacing: 4,
                    children: [
                      Flexible(
                        child: Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.clip,
                          style: AppText.bodyLarge,
                        ),
                      ),
                      if (isVerified)
                        Icon(
                          Icons.verified,
                          color: AppColors.secondaryColor,
                          size: 16,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ), // Placeholder for the right side
          Spacer(),
          Row(
            children: [
              SvgPicture.asset('assets/svgs/call.svg'),
              Gap(20),
              SvgPicture.asset('assets/svgs/video.svg'),
              Gap(20),
              Icon(Icons.more_horiz, color: AppColors.brandBlack),
            ],
          ),
        ],
      ),
    );
  }
}
