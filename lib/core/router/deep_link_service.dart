import 'package:app_links/app_links.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

import '../../shared_features/authentication/blocs/auth_bloc/auth_bloc.dart';

class DeepLinkService {
  final AppLinks _appLinks = AppLinks();
  final AuthBloc authBloc;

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
    debugPrint('Received deep link: $uri');

    // Accept both:
    // - https://muta.fit/subscription/redeem-gift?...
    // - muta://subscription/redeem-gift?...
    final isHttps = uri.scheme == 'https' && uri.host == 'muta.fit';
    final isCustomScheme = uri.scheme == 'muta';

    if (!isHttps && !isCustomScheme) return;

    // Normalize the path
    // From muta://subscription/redeem-gift  →  /subscription/redeem-gift
    // From https://muta.fit/subscription/redeem-gift → /subscription/redeem-gift
    final path = uri.path.startsWith('/') ? uri.path : '/${uri.path}';

    if (!path.startsWith('/subscription/redeem-gift')) return;

    // Keep the full location including query parameters
    final location = uri.query.isNotEmpty ? '$path?${uri.query}' : path;

    debugPrint('Normalized deep link location: $location');

    // Save the full location in the bloc (for redirect after login)
    authBloc.setDeepLink(location);
  }
}
