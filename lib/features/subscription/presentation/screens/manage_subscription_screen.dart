import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/subscription/bloc/manage_subcription_bloc/manage_subcription_bloc.dart';
import 'package:muta_app/features/subscription/presentation/widgets/show_cancel_subscription_modal.dart';

import '../../bloc/manage_subcription_bloc/manage_subscription_bloc_state.dart';
import '../widgets/subscription_plan_card_widget.dart';

class ManageSubscriptionScreen extends StatelessWidget {
  static const name = 'manage-subscription-screen';
  static const path = 'manage-subscription';
  const ManageSubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Manage Subscription'),
        centerTitle: false,
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: BlocBuilder<ManageSubcriptionBloc, ManageSubscriptionBlocState>(
          builder: (context, state) {
            if (state.stateStatus == StateStatus.loading) {
              return Center(
                child: SpinKitFadingCircle(
                  color: AppColors.primaryColor,
                  size: 25,
                ),
              );
            }
            if (state.stateStatus == StateStatus.error) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    spacing: 10,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(state.errorMessage ?? "Something happend"),
                      FilledButton(
                        onPressed: () {
                          context
                              .read<ManageSubcriptionBloc>()
                              .getSubscriptionStatus();
                        },
                        child: Text("Try again"),
                      ),
                    ],
                  ),
                ),
              );
            }

            if (state.activeSubscriptionPlanEntity == null) {
              return Center(child: Text("You are not subscribed yet"));
            }
            final sub = state.activeSubscriptionPlanEntity!;

            return Column(
              children: [
                Text(
                  "You are currently subscribed to MutaFit ${sub.category.durationType.name} Premium Plan",
                  textAlign: TextAlign.center,
                  style: AppText.bodyBase.copyWith(fontWeight: FontWeight.w600),
                ),
                Gap(10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Subscription status: ",
                      style: AppText.bodyBase.copyWith(
                        color: AppColors.neutrals,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      "Active",
                      style: TextStyle(
                        color: Color(0xff00C49A),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Gap(20),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(color: Color(0xff1064C4)),
                  ),

                  child: Text(
                    // "Subscription started: June 1, 2025",
                    "Subscription started: ${DateFormat("MMM d, yyyy").format(sub.startDate)}",
                    style: AppText.tinyText.copyWith(color: Color(0xff1064C4)),
                  ),
                ),
                Gap(39),
                SubscriptionPlanCategoryWidget(
                  categoryEntity: sub.category,
                  isSelected: true,
                  onSelect: () {},
                ),
                Gap(30),
                AppPremiumButton(
                  child: Text("Cancel Subscription", style: AppText.buttonText),
                  onTap: () async {
                    await showCancelSubscriptionModal(context: context);
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
