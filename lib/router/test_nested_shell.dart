import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/features/user_profile/presentation/user_profile_routes.dart';

part 'test_nested_shell.g.dart';

@TypedShellRoute<UserDependencyRouteData>(
  routes: [
    TypedGoRoute<UserProfileRoute>(
      path: '/user-profile',
    )
  ]
)
class UserDependencyRouteData extends ShellRouteData {
  @override
  Widget builder(BuildContext context, GoRouterState state, Widget navigator) {
    return navigator;
  }
}
