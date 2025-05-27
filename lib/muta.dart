import 'package:flutter/material.dart';
import 'package:muta_app/core/theme/app_theme.dart';

import 'package:muta_app/router.dart';
import 'package:toastification/toastification.dart';

class MutaApp extends StatefulWidget {
  const MutaApp({super.key});

  @override
  State<MutaApp> createState() => _MutaAppState();
}

class _MutaAppState extends State<MutaApp> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ToastificationWrapper(
      child: MaterialApp.router(
        routerConfig: AppRouter.router,
        theme: AppTheme.defaultTheme,
        title: 'Muta Fit',
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
