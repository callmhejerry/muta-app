import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/subscription/presentation/widgets/show_confirm_subscription_cancelation.dart';

Future<bool?> showCancelSubscriptionModal({
  required BuildContext context,
  required VoidCallback onCancel,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    constraints: BoxConstraints(maxHeight: MediaQuery.heightOf(context) * .7),
    isScrollControlled: true,
    builder: (context) {
      return Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(45)),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  visualDensity: VisualDensity.compact,
                  splashRadius: 20,
                  padding: EdgeInsets.zero,
                  iconSize: 16,
                  onPressed: () {
                    context.pop();
                  },
                  icon: Icon(Icons.close),
                ),
              ),
              Text("Cancel Subscripion", style: AppText.bodyLarge),
              Gap(11),
              Text(
                "Please let your know why you want to cancel your premium subscription",
                textAlign: TextAlign.center,
                style: AppText.bodyBase.copyWith(color: AppColors.neutrals),
              ),
              Gap(40),
              TextFormField(
                minLines: 3,
                maxLines: 3,
                onTapOutside: (event) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                style: AppText.bodyBase,
                decoration: InputDecoration(
                  hintStyle: AppText.bodyBase.copyWith(
                    color: Color(0xff9CA3AF),
                  ),
                  hintText: 'Write here...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Color(0xffD1D5DB)),
                  ),
                  fillColor: Color(0xffF3F4F6),
                  filled: true,
                ),
              ),
              Gap(29),
              AppPrimaryButton(
                onTap: () async {
                  final hasCancelled = showConfirmSubscriptionCancellationModal(
                    context: context,
                  );
                },
                height: 46,
                child: Text("Proceed", style: AppText.buttonText),
              ),
              Gap(20),
            ],
          ),
        ),
      );
    },
  );
}
