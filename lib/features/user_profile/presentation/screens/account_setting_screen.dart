import 'package:flutter/material.dart';
import 'package:muta_app/core/theme/app_text.dart';

class AccountSettingScreen extends StatelessWidget {
  static const name = 'account-setting';
  static const path = 'account-setting';
  static const coachPath = 'coach/account-setting';
  static const coachName = 'coach-account-setting';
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 35,
            children: [
              Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Email Address',
                    style: AppText.smallText.copyWith(color: Color(0xff737373)),
                  ),
                  Text(
                    'Chinedujeremiah2002@gmail.com',
                    style: AppText.bodyBase.copyWith(color: Color(0xff262626)),
                  ),
                ],
              ),
              Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Phone Number',
                    style: AppText.smallText.copyWith(color: Color(0xff737373)),
                  ),
                  Row(
                    spacing: 20,
                    children: [
                      Expanded(
                        child: Text(
                          "None Added",
                          style: AppText.bodyBase.copyWith(
                            color: Color(0xff262626),
                          ),
                        ),
                      ),
                      Icon(Icons.add, color: Color(0xff737373)),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
