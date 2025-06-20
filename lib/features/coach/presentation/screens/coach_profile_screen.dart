import 'package:flutter/material.dart';

class CoachProfileScreen extends StatelessWidget {
  static const name = 'coach-profile';
  static const path = '/coach-profile';
  const CoachProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Coach Profile')),
      body: SafeArea(child: Center(child: Text('Coach Profile Screen'))),
    );
  }
}
