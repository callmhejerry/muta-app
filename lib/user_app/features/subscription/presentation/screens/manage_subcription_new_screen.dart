import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';

import '../../bloc/manage_subcription_bloc/manage_subcription_bloc.dart';
import '../../bloc/manage_subcription_bloc/manage_subscription_bloc_state.dart';
import '../../entities/active_subscriptoin_plan_entity.dart';
import '../routes/subscription_route.dart';
import '../widgets/show_cancel_subscription_modal.dart';

class ManageSubscriptionNewScreen extends StatefulWidget {
  const ManageSubscriptionNewScreen({super.key});

  @override
  State<ManageSubscriptionNewScreen> createState() =>
      _ManageSubscriptionNewScreenState();
}

class _ManageSubscriptionNewScreenState
    extends State<ManageSubscriptionNewScreen> {
  late final ManageSubcriptionBloc bloc;

  @override
  void initState() {
    super.initState();

    bloc = context.read();
    bloc.getSubscriptionStats();
    if (bloc.state.activeSubscriptionPlanEntity == null) {
      bloc.getSubscriptionStatus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Manage Subscription"),
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: SingleChildScrollView(
        padding: .symmetric(horizontal: 20),
        child: BlocBuilder<ManageSubcriptionBloc, ManageSubscriptionBlocState>(
          builder: (context, state) {
            return Column(
              spacing: 16,
              crossAxisAlignment: .start,
              children: [
                SizedBox(),
                if (state.activeSubscriptionPlanEntity != null)
                  _PremiumSubscriptionCard(
                    activeSubscription: state.activeSubscriptionPlanEntity!,
                  ),

                ...switch (state.getSubscriptionStatsStatus) {
                  .success => [
                    Container(
                      padding: .all(24),
                      decoration: boxDecoration(),
                      child: Row(
                        spacing: 10,
                        children: [
                          Icon(Icons.access_time),
                          Expanded(
                            child: Text(
                              "Subscription Days Left",
                              style: AppText.bodyLarge.copyWith(
                                color: Color(0xff4B5563),
                              ),
                            ),
                          ),
                          Text(
                            state
                                .subscriptionStatResponseModel!
                                .subscription
                                .daysLeft
                                .toString(),
                            style: AppText.bodyLarge,
                          ),
                        ],
                      ),
                    ),
                    InkWell(
                      borderRadius: .circular(10),
                      onTap: () {
                        const SubscriptionHistoryRoute().push(context);
                      },
                      child: Container(
                        padding: .all(24),
                        decoration: boxDecoration(),
                        child: Row(
                          spacing: 10,
                          children: [
                            Icon(Icons.history),
                            Expanded(
                              child: Text(
                                "Subscription History",
                                style: AppText.bodyLarge.copyWith(
                                  color: Color(0xff4B5563),
                                ),
                              ),
                            ),
                            Icon(
                              Icons.keyboard_arrow_right_sharp,
                              color: Color(0xff737373),
                            ),
                          ],
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        const CouponCodesRoute().push(context);
                      },
                      child: Container(
                        padding: .all(24),
                        decoration: boxDecoration(),
                        child: Row(
                          spacing: 10,
                          children: [
                            SvgPicture.asset("assets/svgs/ticket.svg"),
                            Expanded(
                              child: Row(
                                spacing: 10,
                                children: [
                                  Text(
                                    "Coupons Used",
                                    style: AppText.bodyLarge.copyWith(
                                      color: Color(0xff4B5563),
                                    ),
                                  ),
                                  Text(
                                    state
                                        .subscriptionStatResponseModel!
                                        .coupons
                                        .usedCount
                                        .toString(),
                                    style: AppText.bodyLarge,
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.keyboard_arrow_right_sharp,
                              color: Color(0xff737373),
                            ),
                          ],
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        const GiftSentRoute().push(context);
                      },
                      child: Container(
                        padding: .all(24),
                        decoration: boxDecoration(),
                        child: Row(
                          spacing: 10,
                          children: [
                            SvgPicture.asset("assets/svgs/gifts.svg"),
                            Expanded(
                              child: Row(
                                spacing: 10,
                                children: [
                                  Text(
                                    "Gifts Sent",
                                    style: AppText.bodyLarge.copyWith(
                                      color: Color(0xff4B5563),
                                    ),
                                  ),
                                  Text(
                                    state
                                        .subscriptionStatResponseModel!
                                        .coupons
                                        .giftSentCount
                                        .toString(),
                                    style: AppText.bodyLarge,
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.keyboard_arrow_right_sharp,
                              color: Color(0xff737373),
                            ),
                          ],
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        const GiftReceivedRoute().push(context);
                      },
                      child: Container(
                        padding: .all(24),
                        decoration: boxDecoration(),
                        child: Row(
                          spacing: 10,
                          children: [
                            SvgPicture.asset("assets/svgs/gifts.svg"),
                            Expanded(
                              child: Row(
                                spacing: 10,
                                children: [
                                  Text(
                                    "Gifts Received",
                                    style: AppText.bodyLarge.copyWith(
                                      color: Color(0xff4B5563),
                                    ),
                                  ),
                                  Text(
                                    state
                                        .subscriptionStatResponseModel!
                                        .coupons
                                        .giftReceivedCount
                                        .toString(),
                                    style: AppText.bodyLarge,
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.keyboard_arrow_right_sharp,
                              color: Color(0xff737373),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                  .error => [
                    Center(
                      child: Column(
                        children: [
                          Text(
                            state.subscriptionStatsErrorMessage ??
                                "Something went wrong",
                            textAlign: .center,
                          ),
                          TextButton(
                            child: Text("Try again"),
                            onPressed: () {
                              bloc.getSubscriptionStats();
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                  .loading => [
                    Center(
                      child: SizedBox.square(
                        dimension: 25,
                        child: CircularProgressIndicator(
                          color: AppColors.primaryColor,
                          strokeWidth: 2,
                        ),
                      ),
                    ),
                  ],

                  _ => [],
                },

                Gap(30),
              ],
            );
          },
        ),
      ),
    );
  }

  BoxDecoration boxDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: .circular(10),
      border: .all(color: Color(0xffD1D5DB), width: 1.5),
    );
  }
}

class _PremiumSubscriptionCard extends StatelessWidget {
  final ActiveSubscriptoinPlanEntity activeSubscription;
  const _PremiumSubscriptionCard({required this.activeSubscription});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: .all(24),

      decoration: BoxDecoration(
        borderRadius: .circular(10),
        border: .all(color: Color(0xffD1D5DB), width: 1.5),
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
        crossAxisAlignment: .start,
        children: [
          Column(
            crossAxisAlignment: .start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text("Muta premium", style: AppText.bodyLarge),
                  ),
                  Row(
                    spacing: 6,
                    children: [
                      Container(
                        height: 16,
                        width: 16,
                        decoration: BoxDecoration(
                          color: Color(0xff00C49A),
                          shape: .circle,
                          border: .all(color: Color(0xffB3EDE1), width: 4),
                        ),
                      ),
                      Text(
                        "Active",
                        style: AppText.smallText.copyWith(fontWeight: .bold),
                      ),
                    ],
                  ),
                ],
              ),
              Gap(10),
              Container(
                padding: .symmetric(horizontal: 16, vertical: 3),
                decoration: BoxDecoration(
                  color: Color(0xffFFF0EB),
                  borderRadius: .circular(50),
                  border: .all(color: AppColors.accent),
                ),
                child: Row(
                  mainAxisSize: .min,
                  spacing: 5,
                  children: [
                    Icon(Icons.star_rounded, color: AppColors.accent),
                    Text("Monthly Membership", style: AppText.smallText),
                  ],
                ),
              ),
              Gap(16),
              Text(
                "Expires on ${DateFormat("MMMM dd, yyyy").format(activeSubscription.endDate)}",
                style: AppText.bodyBase.copyWith(color: Color(0xff4B5563)),
              ),
            ],
          ),
          Gap(20),
          Row(
            spacing: 16,
            children: [
              Container(
                padding: .symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.accent,
                  borderRadius: .circular(30),
                ),
                child: Text(
                  "Premium features",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: .w600,
                    color: Colors.white,
                  ),
                ),
              ),
              Expanded(child: Divider(color: Color(0xff9CA3AF))),
            ],
          ),
          Gap(16),
          Column(
            spacing: 16,
            children:
                [
                      "Get access to certified fitness coaches who guide your journey.",
                      "Search and filter coaches by goal, style, and experience.",
                      "Ask questions, get motivation, and stay accountable via chat.",
                      "Schedule calls with your coach for real-time support and feedback.",
                      "Get deeper insights with expanded tracking and visual charts.",
                    ]
                    .map(
                      (content) => Row(
                        spacing: 8,
                        crossAxisAlignment: .start,
                        children: [
                          Icon(Icons.check, color: AppColors.accent, size: 16),
                          Expanded(
                            child: Text(content, style: AppText.smallText),
                          ),
                        ],
                      ),
                    )
                    .toList(),
          ),
          Gap(20),
          AppSecondaryButton(
            onTap: () async {
              await showCancelSubscriptionModal(context: context);
            },
            color: AppColors.accent,
            child: Text(
              "Cancel Subscription",
              style: AppText.buttonText.copyWith(color: AppColors.accent),
            ),
          ),
        ],
      ),
    );
  }
}
