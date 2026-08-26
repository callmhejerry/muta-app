import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/utils/get_bmi_pointer_position.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/analysis/presentation/screens/analysis_screen.dart';
import 'package:muta_app/features/home/blocs/home_bloc/home_bloc.dart';
import 'package:muta_app/features/home/presentation/widgets/coupon_balance_widget.dart';
import 'package:muta_app/features/subscription/bloc/manage_subcription_bloc/manage_subcription_bloc.dart';
import 'package:muta_app/features/subscription/entities/active_subscriptoin_plan_entity.dart';
import 'package:muta_app/features/subscription/presentation/screens/manage_subscription_screen.dart';
import 'package:muta_app/features/subscription/presentation/screens/premuim_notice_screen.dart';
import 'package:muta_app/features/user_profile/entites/user_profile_entity.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/features/user_profile/presentation/screens/account_setting_screen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/notification_setting_screeen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/personal_overview_screen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/security_screen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/support_screen.dart';
import 'package:muta_app/features/user_profile/presentation/widget/logout_dialog.dart';
import 'package:muta_app/features/user_profile/presentation/widget/profile_tile_widget.dart';
import 'package:muta_app/locator.dart';

import '../../../home/blocs/home_bloc/home_bloc_state.dart';
import '../../../subscription/bloc/manage_subcription_bloc/manage_subscription_bloc_state.dart';
import '../../../subscription/data/models/coupon_balance_response_dto.dart';
import '../../entites/user_entity.dart';

class UserProfileScreen extends StatefulWidget {
  static const name = 'user-profile';
  static const path = '/user-profile';
  const UserProfileScreen({super.key});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  late final ManageSubcriptionBloc manageSubcriptionBloc;
  @override
  void initState() {
    super.initState();
    manageSubcriptionBloc = context.read<ManageSubcriptionBloc>();
    if (manageSubcriptionBloc.state.stateStatus != StateStatus.success) {
      manageSubcriptionBloc.getSubscriptionStatus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: SafeArea(
          child: Column(
            children: [
              Gap(20),
              BlocSelector<HomeBloc, HomeBlocState, CouponBalanceResponseDTO?>(
                selector: (state) {
                  return state.couponBalance;
                },
                builder: (context, state) {
                  if (state == null) {
                    return SizedBox();
                  }
                  return CouponBalanceWidget(
                    balance: state.balance,
                    onRefresh: () {
                      context.read<HomeBloc>().loadHomeScreen();
                    },
                  );
                },
              ),
              Gap(18),
              StreamBuilder(
                initialData: sl<UserRepository>().user,
                stream: sl<UserRepository>().userStream,
                builder: (context, asyncSnapshot) {
                  final user = asyncSnapshot.data;

                  if (user == null) return SizedBox();
                  final bmi = (user.profileEntity as UserProfileEntity).bmi();
                  return InkWell(
                    onTap: () {
                      context.pushNamed(PersonalOverviewScreen.name);
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 25,
                        vertical: 20,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Color(0xffEDEDED)),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Stack(
                                  clipBehavior: Clip.none,
                                  alignment: Alignment.center,
                                  children: [
                                    BlocBuilder<
                                      ManageSubcriptionBloc,
                                      ManageSubscriptionBlocState
                                    >(
                                      builder: (context, state) {
                                        return Visibility(
                                          visible:
                                              state
                                                  .activeSubscriptionPlanEntity !=
                                              null,
                                          child: ClipOval(
                                            child: Container(
                                              height: 52,
                                              width: 52,
                                              color: Colors.deepOrange,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                    CircleAvatar(
                                      radius: 50 / 2,
                                      backgroundColor: Colors.black.withValues(
                                        alpha: .3,
                                      ),
                                      foregroundImage:
                                          user.image?.imageUrl != null
                                          ? CachedNetworkImageProvider(
                                              user.image!.imageUrl!,
                                            )
                                          : null,
                                      child: Center(
                                        child: Icon(
                                          Icons.camera_alt_outlined,
                                          color: Color(0xffEDEDED),
                                        ),
                                      ),
                                    ),
                                    BlocBuilder<
                                      ManageSubcriptionBloc,
                                      ManageSubscriptionBlocState
                                    >(
                                      builder: (context, state) {
                                        return Visibility(
                                          visible:
                                              state
                                                  .activeSubscriptionPlanEntity !=
                                              null,
                                          child: Positioned(
                                            top: 34,
                                            right: 0,
                                            child: SvgPicture.asset(
                                              'assets/svgs/premium-star.svg',
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                                Gap(12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: Text(
                                          '${user.firstName} ${user.lastName}',
                                          style: AppText.smallText,
                                          maxLines: 1,
                                        ),
                                      ),
                                      switch (AppConfig.userType) {
                                        UserType.user => Text(
                                          'BMI: ${bmi ?? 'nill'} (${bmi == null ? 'nill' : getBMIPointerPosition(double.parse(bmi)).status})',
                                          style: TextStyle(
                                            fontSize: 11,
                                            color: Color(0xff737373),
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        UserType.coach => Text(
                                          'Coach',
                                          style: TextStyle(
                                            fontSize: 11,
                                            color: Color(0xff737373),
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      },
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Gap(20),
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            color: Color(0xff737373),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              Gap(19),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Color(0xffEDEDED)),
                ),
                child: Column(
                  children: [
                    ProfileTile(
                      icon: SvgPicture.asset('assets/svgs/account-setting.svg'),
                      title: 'Account Settings',
                      onTap: () {
                        context.pushNamed(AccountSettingScreen.name);
                      },
                    ),
                    Divider(color: Color(0xffEDEDED), height: 0),
                    ProfileTile(
                      icon: SvgPicture.asset(
                        'assets/svgs/analysis-inactive.svg',
                      ),
                      title: 'Analysis',
                      onTap: () {
                        context.pushNamed(AnalysisScreen.name);
                      },
                    ),
                    Divider(color: Color(0xffEDEDED), height: 0),
                    ProfileTile(
                      icon: Icon(Icons.notifications_none_outlined),
                      title: 'Notification & Reminder',
                      onTap: () {
                        context.pushNamed(NotificationSettingScreeen.name);
                      },
                    ),
                    Divider(color: Color(0xffEDEDED), height: 0),
                    StreamBuilder(
                      initialData: sl<UserRepository>().user,
                      stream: sl<UserRepository>().userStream,
                      builder: (context, asyncSnapshot) {
                        if (asyncSnapshot.data == null) {
                          return SizedBox();
                        }
                        final user = asyncSnapshot.data!;
                        if (user.signInMethod ==
                            SignInMethod.emailAndPassword) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ProfileTile(
                                icon: SvgPicture.asset(
                                  'assets/svgs/padlock.svg',
                                ),
                                title: 'Security',
                                onTap: () {
                                  context.pushNamed(SecurityScreen.name);
                                },
                              ),
                              Divider(color: Color(0xffEDEDED), height: 0),
                            ],
                          );
                        }
                        return SizedBox();
                      },
                    ),

                    ProfileTile(
                      icon: SvgPicture.asset('assets/svgs/support.svg'),
                      title: 'Support & Legal',
                      onTap: () {
                        context.pushNamed(SupportScreen.name);
                      },
                    ),
                  ],
                ),
              ),
              Gap(80),
              switch (AppConfig.userType) {
                UserType.user =>
                  BlocBuilder<
                    ManageSubcriptionBloc,
                    ManageSubscriptionBlocState
                  >(
                    builder: (context, state) {
                      if (state.activeSubscriptionPlanEntity != null &&
                          state.activeSubscriptionPlanEntity!.status ==
                              SubcriptionStatus.active) {
                        return AppPremiumButton(
                          child: Text(
                            'Manage subscription',
                            style: AppText.buttonText,
                          ),
                          onTap: () {
                            context.pushNamed(ManageSubscriptionScreen.name);
                          },
                        );
                      }
                      if (state.stateStatus == StateStatus.loading) {
                        return AppSecondaryButton(
                          showLoading: true,
                          child: Text(
                            "Loading...",
                            style: AppText.secButtonText,
                          ),
                          onTap: () {},
                        );
                      }
                      return AppPremiumButton(
                        child: Text(
                          'Upgrade to Muta Premium',
                          style: AppText.buttonText,
                        ),
                        onTap: () {
                          context.pushNamed(ManageSubscriptionScreen.name);
                          // context.pushNamed(PremuimNoticeScreen.name);
                        },
                      );
                    },
                  ),
                UserType.coach => AppPrimaryButton(
                  child: Text(
                    'Add a verification badge',
                    style: AppText.buttonText,
                  ),
                  onTap: () {},
                ),
              },
              Gap(45),
              InkWell(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (contex) {
                      return LogoutDialog();
                    },
                  );
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 25, vertical: 20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Color(0xffEDEDED)),
                  ),
                  child: Row(
                    spacing: 12,
                    children: [
                      Icon(Icons.logout, color: AppColors.error),
                      Text(
                        'Logout',
                        style: AppText.smallText.copyWith(
                          fontWeight: FontWeight.normal,
                          color: AppColors.error,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Gap(20),
            ],
          ),
        ),
      ),
    );
  }
}
