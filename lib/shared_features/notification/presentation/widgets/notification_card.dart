import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/shared_features/notification/domain/entities/notification_entity.dart';

class NotificationCard extends StatelessWidget {
  final NotificationEntity notificationEntity;
  final bool isSelected;
  final bool inSelectMode;
  final VoidCallback? onTap;
  const NotificationCard({
    super.key,
    required this.notificationEntity,
    this.isSelected = false,
    this.inSelectMode = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: notificationEntity,
      builder: (context, _) {
        return InkWell(
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(color: Color(0xffFAFAFA)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 18,
              children: [
                if (inSelectMode)
                  Container(
                    height: 44,
                    width: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: isSelected
                          ? null
                          : Border.all(color: Color(0xff72B1F9)),
                      color: isSelected
                          ? AppColors.primaryColor30
                          : Colors.white,
                    ),
                    child: isSelected
                        ? Center(
                            child: Icon(
                              Icons.check,
                              color: AppColors.primaryColor,
                            ),
                          )
                        : null,
                  )
                else
                  Container(
                    height: 44,
                    width: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xffDADADA),
                    ),
                    child: Center(
                      child: SvgPicture.asset(switch (notificationEntity.type) {
                        NotificationType.weight =>
                          'assets/svgs/notification-weight.svg',
                        NotificationType.challenge =>
                          'assets/svgs/notification-new-challenge.svg',
                        NotificationType.streak =>
                          'assets/svgs/notification-flash.svg',
                        _ => 'assets/svgs/notification-flash.svg',
                      }),
                    ),
                  ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  notificationEntity.title,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    height: 1.5,
                                    fontSize: 15,
                                  ),
                                ),
                                Text(
                                  notificationEntity.description,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    height: 1.5,
                                    fontSize: 14,
                                    color: Color(0xff4b5563),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Gap(30),
                          if (!notificationEntity.isRead)
                            Container(
                              height: 10,
                              width: 10,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xffE56030),
                              ),
                            ),
                        ],
                      ),
                      Gap(11),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            DateFormat(
                              "dd MMM, yyyy hh:mm a",
                            ).format(notificationEntity.createdAt),
                            style: AppText.tinyText.copyWith(
                              color: Color(0xff4b5563),
                            ),
                          ),
                          InkWell(
                            onTap: onTap,
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 2,
                              ),
                              child: Text(
                                'View',
                                style: AppText.tinyText.copyWith(
                                  color: AppColors.primaryColor,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
