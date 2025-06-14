import 'package:flutter/material.dart';

class ChangePasswordScreen extends StatelessWidget {
  static const name = 'change-password';
  static const path = 'change-password';
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('Change Password')));
  }
}
