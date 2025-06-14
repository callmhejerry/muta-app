import 'package:flutter/material.dart';

class UserProfileScreen extends StatelessWidget {
  static const name = 'user-profile';
  static const path = '/user-profile';
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('Profile')));
  }
}
