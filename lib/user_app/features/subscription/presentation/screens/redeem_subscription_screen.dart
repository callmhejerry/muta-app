import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/user_app/features/subscription/bloc/get_subscription_bloc/get_subscription_state.dart';

import '../../../../../core/theme/app_text.dart';
import '../../../../../core/widgets/app_button.dart';
import '../../bloc/get_subscription_bloc/get_subscription_bloc.dart';

import '../../entities/subscription_plan_entity.dart';
import '../routes/subscription_route.dart';

class RedeemSubscriptionScreen extends StatefulWidget {
  final String couponCode;
  final String gifter;
  const RedeemSubscriptionScreen({
    super.key,
    required this.couponCode,
    required this.gifter,
  });

  @override
  State<RedeemSubscriptionScreen> createState() =>
      _RedeemSubscriptionScreenState();
}

class _RedeemSubscriptionScreenState extends State<RedeemSubscriptionScreen> {
  @override
  void initState() {
    super.initState();
    context.read<GetSubscriptionBloc>().getSubscriptionPlan();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<GetSubscriptionBloc, GetSubscriptionState>(
        builder: (context, state) {
          switch (state.stateStatus) {
            case StateStatus.success:
              if (state.subscriptionPlanEntity == null) {
                return SizedBox();
              }
              return RedeemSubscriptionView(
                subscriptionPlanEntity: state.subscriptionPlanEntity!,
                gifter: widget.gifter,
                couponCode: widget.couponCode,
              );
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
    );
  }
}

class RedeemSubscriptionView extends StatelessWidget {
  final SubscriptionPlanEntity subscriptionPlanEntity;
  final String couponCode;
  final String gifter;

  const RedeemSubscriptionView({
    super.key,
    required this.couponCode,
    required this.subscriptionPlanEntity,
    required this.gifter,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: .zero,
      children: [
        SizedBox(
          height: 387,
          width: double.infinity,
          child: Stack(
            children: [
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      end: Alignment.bottomCenter,
                      begin: Alignment.topCenter,
                      // stops: [0, 0.9],
                      colors: [
                        Color(0xffFF865A).withValues(alpha: 0.05),
                        Colors.white,
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 173,
                left: 0,
                right: 0,
                child: Center(
                  child: Image.asset(
                    'assets/images/gift_box.png',
                    fit: BoxFit.cover,
                    height: 160,
                    width: 144,
                  ),
                ),
              ),
              Positioned(
                top: 23,
                left: 20,
                right: 20,
                child: SafeArea(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          SvgPicture.asset(
                            'assets/logo/app_logo.svg',
                            colorFilter: ColorFilter.mode(
                              Colors.white,
                              BlendMode.srcIn,
                            ),
                          ),
                          Positioned(
                            bottom: -10,
                            right: -5,
                            child: Icon(Icons.star, color: Color(0xffFF6B35)),
                          ),
                        ],
                      ),
                      InkWell(
                        onTap: () {
                          context.pop();
                        },
                        child: Icon(Icons.close, color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 14,
            children: [
              Text(
                "You’ve received a MutaFit Premium Gift",
                style: AppText.bodyLarge,
              ),
              Text(
                "$gifter has gifted you a MutaFit Premium subscription to support your health and fitness journey.",
                style: AppText.smallText.copyWith(
                  fontWeight: FontWeight.normal,
                  color: AppColors.neutrals,
                ),
              ),

              Row(
                spacing: 10,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Color(0xffFF6B35),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      'Premium Features',
                      style: AppText.tinyText.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Expanded(child: Divider(color: Color(0xff9CA3AF), height: 0)),
                ],
              ),

              Column(
                spacing: 16,
                children: subscriptionPlanEntity.features.map((content) {
                  return Row(
                    spacing: 8,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.check, color: Color(0xffFF6B35)),
                      Expanded(child: Text(content, style: AppText.smallText)),
                    ],
                  );
                }).toList(),
              ),
            ],
          ),
        ),

        Gap(35),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: AppPremiumButton(
            child: Text('Redeem Gift', style: AppText.buttonText),
            onTap: () {
              SelectCoachRoute(couponCode: couponCode).replace(context);
            },
          ),
        ),
        Gap(17),
      ],
    );
  }
}
