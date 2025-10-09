import 'package:flutter/material.dart';

class UpdatePhoneNumberScreen extends StatelessWidget {
  static const name = 'update-phone-number';
  static const path = 'update-phone-number';
  static const coachName = 'coach-update-phone-number';
  static const coachPath = 'coach/update-phone-number';
  const UpdatePhoneNumberScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('Phone Number')));
  }
}
