import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';

class GiftSentScreen extends StatelessWidget {
  static const name = "gift-sent-screen";
  static const path = "gift-sent";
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
      body: ListView.separated(
        padding: .all(20),
        itemBuilder: (context, index) {
          return GiftCard();
        },
        separatorBuilder: (context, index) => Gap(16),
        itemCount: 10,
      ),
    );
  }
}

class GiftCard extends StatelessWidget {
  const GiftCard({super.key});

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
              Text("Muta Premium - 1 Month", style: AppText.bodyLarge),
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
                      "Serah James",
                      style: AppText.bodyBase.copyWith(
                        fontWeight: .bold,
                        color: Color(0xff4B5563),
                      ),
                    ),
                    Text(
                      "sarahjames@gmail.com",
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
                      "FIT2930",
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
                  "August 20, 2026",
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
                  spacing: 6,
                  mainAxisAlignment: .end,
                  children: [
                    Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        shape: .circle,
                        border: .all(width: 4, color: Color(0xffFFCBCB)),
                        color: AppColors.error,
                      ),
                    ),
                    Text(
                      "Expired",

                      style: AppText.bodyBase.copyWith(
                        fontWeight: .bold,
                        color: Color(0xff4B5563),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
