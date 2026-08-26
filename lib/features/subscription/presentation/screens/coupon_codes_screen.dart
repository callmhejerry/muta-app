import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/subscription/bloc/manage_subcription_bloc/manage_subcription_bloc.dart';
import 'package:muta_app/features/subscription/data/models/subscription_stat_response_model.dart';

import '../../../../core/theme/app_colors.dart';
import '../../bloc/manage_subcription_bloc/manage_subscription_bloc_state.dart';

class CouponCodesScreen extends StatelessWidget {
  static const name = "coupon-code-screen";
  static const path = "coupon-code";

  const CouponCodesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Coupon Codes")),
      body:
          BlocSelector<
            ManageSubcriptionBloc,
            ManageSubscriptionBlocState,
            SubscriptionStatResponseModel?
          >(
            selector: (state) {
              return state.subscriptionStatResponseModel;
            },
            builder: (context, model) {
              if (model == null || model.coupons.used.isEmpty) {
                return Center(
                  child: Padding(
                    padding: .all(20),
                    child: Text("You have no coupon codes"),
                  ),
                );
              }

              return ListView.separated(
                itemBuilder: (context, index) {
                  final item = model.coupons.used[index];
                  return CouponCodeWidget(coupon: item);
                },
                itemCount: model.coupons.used.length,
                separatorBuilder: (context, index) => Gap(12),
                padding: const EdgeInsets.all(20),
              );
            },
          ),
    );
  }
}

class CouponCodeWidget extends StatelessWidget {
  final Used coupon;
  const CouponCodeWidget({super.key, required this.coupon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: .all(24),
      decoration: BoxDecoration(
        borderRadius: .circular(10),
        border: .all(color: Color(0xffD1D5DB)),
        gradient: LinearGradient(
          begin: .topLeft,
          end: .bottomRight,
          colors: [
            Colors.white,
            Color(0xffFFE1D7).withValues(alpha: .5),
            Colors.white,
          ],
        ),
      ),
      child: Column(
        children: [
          Column(
            spacing: 10,
            crossAxisAlignment: .start,
            children: [
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(coupon.code, style: AppText.bodyLarge),
                  Row(
                    spacing: 10,
                    children: [
                      Icon(
                        Icons.circle,
                        color: coupon.used ? Color(0xff9CA3AF) : Colors.green,
                        size: 12,
                      ),
                      Text(
                        coupon.used ? "Used" : "Unused",
                        style: AppText.smallText.copyWith(fontWeight: .bold),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                padding: .symmetric(horizontal: 16, vertical: 3),
                decoration: BoxDecoration(
                  color: Color(0xffFFF0EB),
                  borderRadius: .circular(50),
                  border: .all(color: AppColors.accent),
                ),
                child: Row(
                  spacing: 5,
                  mainAxisSize: .min,
                  children: [
                    Icon(Icons.star_rounded, color: AppColors.accent, size: 18),
                    Text("Premium Plan", style: AppText.smallText),
                  ],
                ),
              ),
              Gap(16),
              Text(
                getExpiryText(coupon.expiresAt),
                style: AppText.bodyBase.copyWith(color: Color(0xff4B5563)),
              ),
              if (!coupon.used) ...[
                Gap(20),
                AppSecondaryButton(
                  onTap: () {},
                  color: AppColors.accent,
                  child: Text(
                    "Apply Coupon",
                    style: AppText.buttonText.copyWith(color: AppColors.accent),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  String getExpiryText(String isoDate) {
    final expiration = DateTime.parse(isoDate).toUtc();
    final now = DateTime.now().toUtc();

    final difference = expiration.difference(now);

    if (difference.isNegative) {
      return 'Expired';
    }

    if (difference.inDays > 0) {
      final days = difference.inDays;
      return days == 1 ? 'Expires in 1 day' : 'Expires in $days days';
    }

    if (difference.inHours > 0) {
      final hours = difference.inHours;
      return hours == 1 ? 'Expires in 1 hour' : 'Expires in $hours hours';
    }

    final minutes = difference.inMinutes;
    return minutes <= 1 ? 'Expires in a minute' : 'Expires in $minutes minutes';
  }
}
