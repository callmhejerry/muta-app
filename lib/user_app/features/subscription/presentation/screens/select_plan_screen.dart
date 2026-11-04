import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import '../../../../../core/enums/state_status.dart';
import '../../../../../core/theme/app_text.dart';
import '../../../../../core/widgets/app_button.dart';
import '../../bloc/get_subscription_bloc/get_subscription_bloc.dart';
import '../../bloc/get_subscription_bloc/get_subscription_state.dart';
import '../../bloc/payment_subscription_bloc/payment_subscription_bloc.dart';
import '../../bloc/payment_subscription_bloc/payment_subscription_state.dart';
import '../../entities/subscription_category_entity.dart';
import '../routes/subscription_route.dart';
import '../widgets/subscription_plan_card_widget.dart';

class SelectPlanScreen extends StatefulWidget {
  final String email;
  final String? phoneNumber;
  final String? recipientName;
  final String? giftMessage;
  final bool isGift;

  const SelectPlanScreen({
    super.key,
    required this.giftMessage,
    required this.email,
    required this.isGift,
    required this.phoneNumber,
    required this.recipientName,
  });

  @override
  State<SelectPlanScreen> createState() => _SelectPlanScreenState();
}

class _SelectPlanScreenState extends State<SelectPlanScreen> {
  late final ValueNotifier<SubscriptionCategoryEntity?>
  selectedSubcriptionCategory;
  @override
  void initState() {
    super.initState();
    context.read<GetSubscriptionBloc>().getSubscriptionPlan();
    selectedSubcriptionCategory = ValueNotifier(null);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Select Plan")),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            Gap(30),
            Text(
              "for ${widget.email}",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.tertiaryColor,
              ),
            ),
            Gap(33),
            BlocConsumer<GetSubscriptionBloc, GetSubscriptionState>(
              listenWhen: (previous, current) {
                return previous.stateStatus != current.stateStatus;
              },
              listener: (context, state) {
                if (state.subscriptionPlanEntity != null) {
                  selectedSubcriptionCategory.value =
                      state.subscriptionPlanEntity!.categories.firstOrNull;
                  if (selectedSubcriptionCategory.value == null) return;
                  context
                      .read<PaymentSubscriptionBloc>()
                      .selectSubscriptionCategory(
                        category: selectedSubcriptionCategory.value!,
                        plan: state.subscriptionPlanEntity!,
                      );
                }
              },
              builder: (context, state) {
                switch (state.stateStatus) {
                  case StateStatus.success:
                    if (state.subscriptionPlanEntity == null) {
                      return SizedBox();
                    }
                    if (state.subscriptionPlanEntity!.categories.isNotEmpty) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ValueListenableBuilder(
                            valueListenable: selectedSubcriptionCategory,
                            builder: (context, value, _) {
                              return Column(
                                spacing: 10,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: state
                                    .subscriptionPlanEntity!
                                    .categories
                                    .map((subscriptionPlanCategory) {
                                      return SubscriptionPlanCategoryWidget(
                                        categoryEntity:
                                            subscriptionPlanCategory,
                                        isSelected:
                                            value?.id ==
                                            subscriptionPlanCategory.id,
                                        onSelect: () {
                                          selectedSubcriptionCategory.value =
                                              subscriptionPlanCategory;
                                          context
                                              .read<PaymentSubscriptionBloc>()
                                              .selectSubscriptionCategory(
                                                category:
                                                    subscriptionPlanCategory,
                                                plan: state
                                                    .subscriptionPlanEntity!,
                                              );
                                        },
                                      );
                                    })
                                    .toList(),
                              );
                            },
                          ),
                          Gap(30),
                          Center(
                            child: Text(
                              'You can opt out of your subscription any time you wish',
                              style: AppText.tinyText,
                              textAlign: TextAlign.center,
                            ),
                          ),
                          Gap(43),
                          BlocBuilder<
                            PaymentSubscriptionBloc,
                            PaymentSubscriptionState
                          >(
                            builder: (context, state) {
                              return AppPremiumButton(
                                showLoading:
                                    state.stateStatus == StateStatus.loading,
                                child: Text(
                                  'Continue',
                                  style: AppText.buttonText,
                                ),
                                onTap: () {
                                  if (widget.isGift) {
                                    context
                                        .read<PaymentSubscriptionBloc>()
                                        .gift(
                                          context: context,
                                          giftMessage: widget.giftMessage,
                                          email: widget.email,
                                          name: widget.recipientName!,
                                          phoneNumber: widget.phoneNumber!,
                                        );
                                  } else {
                                    const SelectCoachRoute().push(context);
                                  }
                                },
                              );
                            },
                          ),
                        ],
                      );
                    }
                    return SizedBox.shrink();
                  case StateStatus.loading:
                    return Center(
                      child: SpinKitFadingCircle(
                        color: AppColors.primaryColor,
                        size: 24,
                      ),
                    );
                  case StateStatus.error:
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 8,
                        children: [
                          Text(
                            state.errorMessage ?? "Something went wrong",
                            textAlign: TextAlign.center,
                          ),
                          IconButton(
                            onPressed: () {
                              context
                                  .read<GetSubscriptionBloc>()
                                  .getSubscriptionPlan();
                            },
                            icon: Icon(Icons.refresh),
                          ),
                        ],
                      ),
                    );
                  default:
                    return Center(
                      child: Text(
                        "Something went wrong",
                        textAlign: TextAlign.center,
                      ),
                    );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
