import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/user_app/features/home/presentation/route/home_route.dart';

import '../../bloc/get_subscription_bloc/get_subscription_bloc.dart';
import '../../bloc/get_subscription_bloc/get_subscription_state.dart';
import '../../entities/subscription_plan_entity.dart';
import '../routes/subscription_route.dart';

class PremuimNoticeScreen extends StatefulWidget {
  const PremuimNoticeScreen({super.key});

  @override
  State<PremuimNoticeScreen> createState() => _PremuimNoticeScreenState();
}

class _PremuimNoticeScreenState extends State<PremuimNoticeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<GetSubscriptionBloc>().getSubscriptionPlan();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: context.canPop(),
      onPopInvokedWithResult: (didPop, result) {
        debugPrint(GoRouter.of(context).state.uri.toString());
        if (didPop) return;
        HomeRoute().go(context);
      },
      child: Scaffold(
        body: BlocBuilder<GetSubscriptionBloc, GetSubscriptionState>(
          builder: (context, state) {
            switch (state.stateStatus) {
              case StateStatus.success:
                if (state.subscriptionPlanEntity == null) {
                  return SizedBox();
                }
                return SubscriptionView(
                  subscriptionPlanEntity: state.subscriptionPlanEntity!,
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
      ),
    );
  }
}

class SubscriptionView extends StatelessWidget {
  final SubscriptionPlanEntity subscriptionPlanEntity;

  const SubscriptionView({super.key, required this.subscriptionPlanEntity});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: SizedBox(
            height: 307,
            width: double.infinity,
            child: Stack(
              children: [
                Positioned.fill(
                  left: 0,
                  right: 0,
                  child: Image.asset(
                    'assets/images/premium.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        end: Alignment.bottomCenter,
                        begin: Alignment.topCenter,
                        stops: [0, 0.9],
                        colors: [
                          Colors.black.withValues(alpha: 0),
                          Colors.white,
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 23,
                  left: 20,
                  right: 20,
                  child: SafeArea(
                    bottom: false,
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
                            if (context.canPop()) {
                              context.pop();
                            } else {
                              HomeRoute().go(context);
                            }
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
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 14,
              children: [
                Text(subscriptionPlanEntity.title, style: AppText.bodyLarge),
                Text(
                  subscriptionPlanEntity.description,
                  style: AppText.smallText.copyWith(
                    fontWeight: FontWeight.normal,
                    color: AppColors.neutrals,
                  ),
                ),

                Row(
                  spacing: 10,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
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
                    Expanded(
                      child: Divider(color: Color(0xff9CA3AF), height: 0),
                    ),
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
                        Expanded(
                          child: Text(content, style: AppText.smallText),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),

        SliverGap(35),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: AppPremiumButton(
              child: Text(
                'Upgrade to MutaFit Premium',
                style: AppText.buttonText,
              ),
              onTap: () {
                MutaFeaturesRoute(
                  $extra: subscriptionPlanEntity.toJson(),
                ).replace(context);
              },
            ),
          ),
        ),
        SliverGap(17),
      ],
    );
  }
}
