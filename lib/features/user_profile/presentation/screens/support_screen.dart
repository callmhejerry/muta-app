import 'package:flutter/material.dart';

class SupportScreen extends StatelessWidget {
  static const name = 'support';
  static const path = 'support';
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('Support & Legal')));
  }
}
