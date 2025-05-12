import 'package:flutter/material.dart';
import 'package:muta_app/core/theme/app_theme.dart';

import 'package:muta_app/router.dart';

class MutaApp extends StatelessWidget {
  const MutaApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.router,
      theme: AppTheme.defaultTheme,
      title: 'Muta App',
      debugShowCheckedModeBanner: false,
    );
  }
}
