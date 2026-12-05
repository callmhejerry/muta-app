import 'package:flutter/material.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';
import 'package:muta_app/locator.dart';

import '../../../../../coach_app/profile/presentation/routes/coach_profile_routes.dart';
import '../user_profile_route/user_profile_route.dart';
import '../widget/logout_dialog.dart';

class AccountSettingScreen extends StatelessWidget {
  const AccountSettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Account Settings')),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 25, vertical: 30),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Color(0xffEDEDED)),
          ),
          child: StreamBuilder(
            initialData: sl<IUserRepository>().user,
            stream: sl<IUserRepository>().userStream,
            builder: (context, asyncSnapshot) {
              final user = asyncSnapshot.data;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 35,
                children: [
                  Column(
                    spacing: 8,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Email Address',
                        style: AppText.smallText.copyWith(
                          color: Color(0xff737373),
                        ),
                      ),

                      Text(
                        user?.email ?? '',
                        style: AppText.bodyBase.copyWith(
                          color: Color(0xff262626),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    spacing: 8,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Phone Number',
                        style: AppText.smallText.copyWith(
                          color: Color(0xff737373),
                        ),
                      ),
                      Row(
                        spacing: 20,
                        children: [
                          Expanded(
                            child: Text(
                              user?.phoneNumber ?? "None Added",
                              style: AppText.bodyBase.copyWith(
                                color: Color(0xff262626),
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              if (AppConfig.userType == UserType.coach) {
                                const CoachPhoneNumberVerificationRoute().push(
                                  context,
                                );
                              } else {
                                const PhoneNumberVerificationRoute().push(
                                  context,
                                );
                              }
                            },
                            icon: Icon(Icons.add, color: Color(0xff737373)),
                          ),
                        ],
                      ),
                    ],
                  ),

                  InkWell(
                    onTap: () {
                      // #5: this used to open the logout dialog
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (contex) {
                          return const DeleteAccountDialog();
                        },
                      );
                    },
                    child: Text(
                      "Delete account",
                      style: AppText.bodyBase.copyWith(color: AppColors.error),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
