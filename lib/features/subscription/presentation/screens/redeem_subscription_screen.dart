import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/app_text_field.dart';
import 'package:muta_app/features/subscription/bloc/manage_subcription_bloc/manage_subcription_bloc.dart';
import 'package:muta_app/features/subscription/bloc/redeem_subscription_bloc/redeem_subscription_bloc.dart';
import 'package:muta_app/features/subscription/presentation/widgets/redeem_successful_bottom_sheet.dart';

import '../../bloc/redeem_subscription_bloc/redeem_subscription_state.dart';

class RedeemSubscriptionScreen extends StatefulWidget {
  static const name = "redeem-subscription";
  static const path = '/redeem-code';
  const RedeemSubscriptionScreen({super.key});

  @override
  State<RedeemSubscriptionScreen> createState() =>
      _RedeemSubscriptionScreenState();
}

class _RedeemSubscriptionScreenState extends State<RedeemSubscriptionScreen> {
  late final TextEditingController redeemTextController;
  late RedeemSubscriptionBloc bloc;

  @override
  void initState() {
    super.initState();
    bloc = context.read<RedeemSubscriptionBloc>();
    redeemTextController = TextEditingController();
  }

  @override
  void dispose() {
    redeemTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Redeem Subscription')),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Gap(40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: [
                  Text("Redeem Premium Subscription", style: AppText.bodyLarge),
                  Gap(16),
                  Text(
                    "You've been gifted a Premium subcription\nMuta Fit!",
                    textAlign: TextAlign.center,
                    style: AppText.smallText,
                  ),
                  Gap(60),
                  AppTextField(
                    controller: redeemTextController,
                    hintText: "MutaG-",
                    title: Text(
                      "Enter redeem code to gain access",
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ),
                  Gap(30),
                  ValueListenableBuilder(
                    valueListenable: redeemTextController,
                    builder: (context, value, child) {
                      return BlocConsumer<
                        RedeemSubscriptionBloc,
                        RedeemSubscriptionState
                      >(
                        listener: (context, state) {
                          if (state.stateStatus == StateStatus.success) {
                            context
                                .read<ManageSubcriptionBloc>()
                                .getSubscriptionStatus();
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              builder: (context) {
                                return RedeemSuccessfulBottomSheet();
                              },
                            );
                          }
                        },
                        builder: (context, state) {
                          return AppPrimaryButton(
                            isDisabled: value.text.trim().isEmpty,
                            showLoading:
                                state.stateStatus == StateStatus.loading,
                            child: Text("Redeem", style: AppText.buttonText),
                            onTap: () {
                              bloc.redeemSubscription(
                                redeemCode: redeemTextController.text,
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
            Spacer(),
            Align(
              alignment: Alignment.centerRight,
              child: SvgPicture.asset(
                'assets/svgs/muta-fit-wave-2.svg',
                fit: BoxFit.cover,
              ),
            ),
            Gap(17),
          ],
        ),
      ),
    );
  }
}
