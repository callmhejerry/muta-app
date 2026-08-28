import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/user_app/features/subscription/presentation/routes/subscription_route.dart';

import '../../bloc/manage_subcription_bloc/manage_subcription_bloc.dart';
import '../../bloc/manage_subcription_bloc/manage_subscription_bloc_state.dart';
import '../../data/models/subscription_stat_response_model.dart';

class GiftSentScreen extends StatelessWidget {
  const GiftSentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Gifts Sent"),
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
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
              if (model == null || model.coupons.giftsSent.isEmpty) {
                return const Center(child: Text("No gifts sent yet"));
              }
              return ListView.separated(
                padding: .all(20),
                itemBuilder: (context, index) {
                  final gift = model.coupons.giftsSent[index];
                  return GiftCard(
                    couponCode: gift.code,
                    giftedTo: "",
                    giftedToEmail: gift.recipientEmail,
                    giftedToPhone: gift.phoneNumber,
                    expiresAt: gift.expiresAt,
                    used: gift.used,
                    date: DateFormat(
                      "MMM dd, yyyy",
                    ).format(DateTime.parse(gift.createdAt)),
                  );
                },
                separatorBuilder: (context, index) => Gap(16),
                itemCount: model.coupons.giftsSent.length,
              );
            },
          ),
    );
  }
}

class GiftCard extends StatelessWidget {
  final String giftedTo;
  final String giftedToEmail;
  final String giftedToPhone;
  final String couponCode;
  final String date;
  final bool used;
  final String expiresAt;

  const GiftCard({
    super.key,
    required this.giftedTo,
    required this.giftedToEmail,
    required this.giftedToPhone,
    required this.couponCode,
    required this.date,

    required this.used,
    required this.expiresAt,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: .all(24),
      decoration: BoxDecoration(
        border: .all(color: Color(0xffD1D5DB)),
        borderRadius: .circular(10),
      ),
      child: Column(
        crossAxisAlignment: .start,
        spacing: 16,
        children: [
          Column(
            spacing: 10,
            crossAxisAlignment: .start,
            children: [
              Text("Muta Premium", style: AppText.bodyLarge),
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
            ],
          ),
          Row(
            spacing: 10,
            crossAxisAlignment: .start,
            children: [
              Text(
                "Gifted to:",
                style: AppText.bodyBase.copyWith(color: Color(0xff4B5563)),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: .end,
                  children: [
                    Text(
                      giftedTo,
                      style: AppText.bodyBase.copyWith(
                        fontWeight: .bold,
                        color: Color(0xff4B5563),
                      ),
                    ),
                    Text(
                      giftedToEmail,
                      style: AppText.tinyText.copyWith(
                        color: Color(0xff4B5563),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Row(
            children: [
              Text(
                "Coupon Code:",
                style: AppText.bodyBase.copyWith(color: Color(0xff4B5563)),
              ),
              Expanded(
                child: Row(
                  spacing: 5,
                  mainAxisAlignment: .end,
                  children: [
                    Text(
                      couponCode,
                      style: AppText.bodyBase.copyWith(
                        color: Color(0xff4B5563),
                        fontWeight: .bold,
                      ),
                    ),
                    SvgPicture.asset("assets/svgs/copy.svg"),
                  ],
                ),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  "Date:",
                  style: AppText.bodyBase.copyWith(color: Color(0xff4B5563)),
                ),
              ),
              Expanded(
                child: Text(
                  date,
                  textAlign: .right,
                  style: AppText.bodyBase.copyWith(
                    fontWeight: .bold,
                    color: Color(0xff4B5563),
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  "Status:",
                  style: AppText.bodyBase.copyWith(color: Color(0xff4B5563)),
                ),
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: .end,
                  spacing: 6,
                  children: [
                    Container(
                      height: 16,
                      width: 16,
                      decoration: BoxDecoration(
                        shape: .circle,
                        color: switch (getStatus(
                          used,
                          expiresAt,
                        ).toLowerCase()) {
                          "activated" => Color(0xff00C49A),
                          "pending" => Color(0xffFFA726),
                          "expired" => Color(0xffFF5252),
                          _ => Color(0xffFF5252),
                        },
                        border: .all(
                          color: switch (getStatus(
                            used,
                            expiresAt,
                          ).toLowerCase()) {
                            "activated" => Color(0xffB3EDE1),
                            "pending" => Color(0xffFFE5BE),
                            "expired" => Color(0xffFFCBCB),
                            _ => Color(0xffB3EDE1),
                          },
                          width: 4,
                        ),
                      ),
                    ),
                    Text(
                      getStatus(used, expiresAt),
                      style: AppText.smallText.copyWith(fontWeight: .bold),
                    ),
                  ],
                ),
              ),
            ],
          ),

          if (getStatus(used, expiresAt).toLowerCase() == "pending")
            AppSecondaryButton(
              child: Text(
                "Activate now",
                style: AppText.buttonText.copyWith(
                  color: AppColors.primaryColor,
                ),
              ),
              onTap: () {
                SelectCoachRoute(couponCode: couponCode).push(context);
              },
            ),
        ],
      ),
    );
  }

  String getStatus(bool used, String expiresAt) {
    if (used) return "Activated";
    final expiry = DateTime.parse(expiresAt);
    if (expiry.isBefore(DateTime.now())) return "Expired";

    if (expiry.isAfter(DateTime.now()) && !used) {
      return "Pending";
    }
    return "Expired";
  }
}
