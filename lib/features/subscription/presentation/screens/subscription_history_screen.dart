import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/int_extention.dart';
import 'package:muta_app/features/subscription/data/models/subscription_stat_response_model.dart';

import '../../bloc/manage_subcription_bloc/manage_subcription_bloc.dart';
import '../../bloc/manage_subcription_bloc/manage_subscription_bloc_state.dart';

class SubscriptionHistoryScreen extends StatelessWidget {
  static const name = 'subscription-history';
  static const path = 'subscription-history';
  const SubscriptionHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Subscription History")),
      body:
          BlocSelector<
            ManageSubcriptionBloc,
            ManageSubscriptionBlocState,
            SubscriptionStatResponseModel?
          >(
            selector: (state) => state.subscriptionStatResponseModel,
            builder: (context, state) {
              if (state == null || state.subscription.history.isEmpty) {
                return Center(child: Text("No subscription history found"));
              }
              return ListView.separated(
                separatorBuilder: (context, index) => Gap(10),
                itemCount: state.subscription.history.length,
                padding: .symmetric(horizontal: 20, vertical: 20),
         
               
                itemBuilder: (context, index) {
                  final item = state.subscription.history[index];
                  final purchaseDate = DateFormat(
                    "MMM dd, yyyy",
                  ).format(DateTime.parse(item.createdAt));
                  return Container(
                    padding: .all(24),
                    decoration: BoxDecoration(
                      borderRadius: .circular(10),
                      color: Colors.white,
                      border: .all(color: Color(0xffD1D5DB), width: 1.5),
                    ),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Column(
                          crossAxisAlignment: .start,
                          children: [
                            Row(
                              mainAxisAlignment: .spaceBetween,
                              children: [
                                Text("Muta Premium", style: AppText.bodyLarge),
                                Row(
                                  spacing: 6,
                                  children: [
                                    Container(
                                      height: 16,
                                      width: 16,
                                      decoration: BoxDecoration(
                                        shape: .circle,
                                        color: switch (item.status
                                            .toLowerCase()) {
                                          "active" => Color(0xff00C49A),
                                          "pending" => Color(0xffFFA726),
                                          "cancelled" ||
                                          "expired" => Color(0xffFF5252),
                                          _ => Color(0xffFF5252),
                                        },
                                        border: .all(
                                          color: switch (item.status
                                              .toLowerCase()) {
                                            "active" => Color(0xffB3EDE1),
                                            "pending" => Color(0xffFFE5BE),
                                            "cancelled" ||
                                            "expired" => Color(0xffFFCBCB),
                                            _ => Color(0xffB3EDE1),
                                          },
                                          width: 4,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      item.status,
                                      style: AppText.smallText.copyWith(
                                        fontWeight: .bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Gap(10),
                            Container(
                              padding: .symmetric(horizontal: 16, vertical: 3),
                              decoration: BoxDecoration(
                                borderRadius: .circular(50),
                                color: Color(0xffFFF0EB),
                                border: .all(color: Color(0xffFF6B35)),
                              ),
                              child: Row(
                                mainAxisSize: .min,
                                spacing: 5,
                                children: [
                                  Icon(
                                    Icons.star_rounded,
                                    color: AppColors.accent,
                                    size: 18,
                                  ),
                                  Text(
                                    "Premium Plan",
                                    style: AppText.smallText,
                                  ),
                                ],
                              ),
                            ),
                            Gap(16),
                            Text(
                              "Purchased $purchaseDate",
                              style: AppText.bodyBase.copyWith(
                                color: Color(0xff4B5563),
                              ),
                            ),
                            Gap(20),
                            Text(5000.formatToNaira(), style: AppText.h4),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
    );
  }
}
