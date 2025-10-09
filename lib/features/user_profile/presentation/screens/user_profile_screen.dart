import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/utils/get_bmi_pointer_position.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/authentication/model/repository/auth_repository.dart';
import 'package:muta_app/features/subscription/presentation/screens/premuim_notice_screen.dart';
import 'package:muta_app/features/user_profile/entites/user_profile_entity.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/features/user_profile/presentation/screens/account_setting_screen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/change_password_screen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/personal_overview_screen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/support_screen.dart';
import 'package:muta_app/features/user_profile/presentation/widget/logout_dialog.dart';
import 'package:muta_app/features/user_profile/presentation/widget/profile_tile_widget.dart';
import 'package:muta_app/locator.dart';

class UserProfileScreen extends StatelessWidget {
  static const name = 'user-profile';
  static const path = '/user-profile';
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            Gap(20),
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
                    padding: EdgeInsets.symmetric(horizontal: 25, vertical: 20),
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
                                  ClipOval(
                                    child: Container(
                                      height: 52,
                                      width: 52,
                                      color: Colors.deepOrange,
                                    ),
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
                                  Positioned(
                                    top: 34,
                                    right: 0,
                                    child: SvgPicture.asset(
                                      'assets/svgs/premium-star.svg',
                                    ),
                                  ),
                                ],
                              ),
                              Gap(12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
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
                    icon: SvgPicture.asset('assets/svgs/padlock.svg'),
                    title: 'Security',
                    onTap: () {
                      context.pushNamed(ChangePasswordScreen.name);
                    },
                  ),
                  Divider(color: Color(0xffEDEDED), height: 0),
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
              UserType.user => AppPremiumButton(
                child: Text(
                  'Upgrade to Muta Premium',
                  style: AppText.buttonText,
                ),
                onTap: () {
                  context.pushNamed(PremuimNoticeScreen.name);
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
    );
  }
}
