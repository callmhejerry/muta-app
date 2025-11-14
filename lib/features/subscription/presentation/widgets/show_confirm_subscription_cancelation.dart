import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/subscription/bloc/manage_subcription_bloc/manage_subcription_bloc.dart';

import '../../bloc/manage_subcription_bloc/manage_subscription_bloc_state.dart';

Future<bool?> showConfirmSubscriptionCancellationModal({
  required BuildContext context,
  required String reason,
}) async {
  return showModalBottomSheet<bool>(
    context: context,
    builder: (context) {
      return Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(45),
            topRight: Radius.circular(45),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    context.pop(false);
                  },
                  icon: Icon(Icons.arrow_back_ios),
                ),
                Text(
                  "Confirm cancellation",
                  style: AppText.bodyLarge.copyWith(
                    color: AppColors.brandBlack,
                  ),
                ),
                IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    context.pop(false);
                  },
                  icon: Icon(Icons.close),
                ),
              ],
            ),
            Gap(5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                spacing: 11,
                children: [
                  Text(
                    "By cancelling your subscription, you’ll lose all access to premium features.",
                    textAlign: TextAlign.center,
                    style: AppText.bodyBase.copyWith(color: AppColors.neutrals),
                  ),
                ],
              ),
            ),
            Gap(35),
            Row(
              spacing: 10,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    'Premium Features',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Expanded(child: Container(color: Color(0xff9CA3AF), height: 1)),
              ],
            ),
            Gap(20),
            Column(
              spacing: 16,
              crossAxisAlignment: CrossAxisAlignment.start,
              children:
                  [
                        "Get access to certified fitness coaches who guide your journey.",
                        "Search and filter coaches by goal, style, and experience.",
                        "Ask questions, get motivation, and stay accountable via chat.",
                        "Schedule calls with your coach for real-time support and feedback.",
                        "Get deeper insights with expanded tracking and visual charts.",
                      ]
                      .map(
                        (text) => Row(
                          spacing: 8,
                          children: [
                            Icon(Icons.check, color: AppColors.accent),
                            Expanded(
                              child: Text(
                                text,
                                style: AppText.smallText.copyWith(
                                  color: AppColors.brandBlack,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                      .toList(),
            ),

            Gap(40),
            BlocConsumer<ManageSubcriptionBloc, ManageSubscriptionBlocState>(
              listenWhen:
                  (previous, current) =>
                      previous.cancelSubscriptionStatus !=
                      current.cancelSubscriptionStatus,
              listener: (context, state) {
                if (state.cancelSubscriptionStatus == StateStatus.success) {
                  if (context.mounted) {
                    context.pop(true);
                  }
                }
              },
              builder: (context, state) {
                return AppPrimaryErrorButton(
                  showLoading:
                      state.cancelSubscriptionStatus == StateStatus.loading,
                  child: Text("Cancel Subscription", style: AppText.buttonText),
                  onTap: () {
                    final ManageSubcriptionBloc manageSubcriptionBloc =
                        context.read<ManageSubcriptionBloc>();

                    manageSubcriptionBloc.cancelSubscription(reason: reason);
                  },
                );
              },
            ),
            Gap(10),
          ],
        ),
      );
    },
    isScrollControlled: true,
    constraints: BoxConstraints(maxHeight: MediaQuery.heightOf(context) * .7),
  );
}
