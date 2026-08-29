import 'package:app_links/app_links.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

import '../../shared_features/authentication/blocs/auth_bloc/auth_bloc.dart';

class DeepLinkService {
  final AppLinks _appLinks = AppLinks();
  final AuthBloc authBloc; // or whatever you use

  DeepLinkService({required this.authBloc});

  Future<void> init(GoRouter router) async {
    // Cold start
    final initial = await _appLinks.getInitialLink();
    if (initial != null) {
      _process(initial, router);
    }

    // Warm / background links
    _appLinks.uriLinkStream.listen((uri) {
      _process(uri, router);
    });
  }

  void _process(Uri uri, GoRouter router) {
    if (uri.host != 'muta.fit' || !uri.path.startsWith('/redeem-gift')) return;
    debugPrint('Processing deep link: ${uri.path}');

    // Save the path; redirect will handle navigation
    authBloc.setDeepLink(uri.path);
  }
}
