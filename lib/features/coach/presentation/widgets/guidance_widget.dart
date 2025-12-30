import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_config.dart';

import '../../domain/entity/coach_guidance_entity.dart';

class GuidanceWidget extends StatelessWidget {
  final CoachGuidanceEntity guidanceEntity;
  final VoidCallback? onEdit;
  final VoidCallback? markAsDone;
  final VoidCallback? onRetry;

  const GuidanceWidget({
    super.key,
    required this.guidanceEntity,
    required this.onEdit,
    required this.onRetry,
    required this.markAsDone,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: guidanceEntity,
      builder: (context, child) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xffE7F2FE),
            borderRadius: BorderRadius.circular(7),
            border: Border.all(color: Color(0xffD1D5DB)),
          ),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                guidanceEntity.text,
                style: AppText.bodyBase.copyWith(color: AppColors.neutrals),
              ),
              const Divider(height: 28),
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(
                    DateFormat(
                      'h:mm a | E, MMM d',
                    ).format(guidanceEntity.createdAt),
                  ),

                  _buildStatusWidget(),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatusWidget() {
    switch (guidanceEntity.status) {
      case .sending:
        return SpinKitFadingCircle(color: AppColors.primaryColor, size: 20);
      case .failed:
        return GestureDetector(
          onTap: onRetry,
          child: Row(
            children: [
              Icon(Icons.error_outline, color: Colors.red, size: 16),
              Text("Retry", style: TextStyle(color: Colors.red)),
            ],
          ),
        );
      case .sent:
        return InkWell(
          onTap: AppConfig.userType == UserType.coach ? onEdit : markAsDone,
          child: Row(
            spacing: 4,
            children: [
              Text(
                AppConfig.userType == .coach ? "Edit" : "Done",
                style: AppText.bodyBase.copyWith(color: AppColors.primaryColor),
              ),
              Icon(
                AppConfig.userType == .coach ? Icons.edit : Icons.check,
                size: 14,
                color: AppColors.primaryColor,
              ),
            ],
          ),
        );
      case .pending:
        if (AppConfig.userType == .user) {
          return InkWell(
            onTap: markAsDone,
            child: Row(
              spacing: 5,
              children: [
                Text(
                  "Mark as done",
                  style: AppText.bodyBase.copyWith(
                    color: AppColors.primaryColor,
                  ),
                ),
                Icon(Icons.check, size: 16, color: AppColors.primaryColor),
              ],
            ),
          );
        }
        return SizedBox();
      default:
        return SizedBox();
    }
  }
}
