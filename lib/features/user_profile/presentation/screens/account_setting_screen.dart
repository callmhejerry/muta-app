import 'package:flutter/material.dart';

class AccountSettingScreen extends StatelessWidget {
  static const name = 'account-setting';
  static const path = 'account-setting';
  const AccountSettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('Account Settings')));
  }
}
