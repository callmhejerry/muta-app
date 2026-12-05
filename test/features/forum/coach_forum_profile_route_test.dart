import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/coach_app/routes/coach_app_routes.dart';
import 'package:muta_app/core/enums/fitness_level.dart';
import 'package:muta_app/core/router/coach_shell_route.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/shared_features/forum/presentation/routes/coach_forum_route.dart';
import 'package:muta_app/shared_features/forum/presentation/screens/forum_view_user_profile_screen.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_entity.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_profile_entity.dart';

void main() {
  testWidgets('coach can open a member profile and return to the forum', (
    tester,
  ) async {
    const member = UserEntity(
      id: 'member-1',
      firstName: 'Forum',
      lastName: 'Member',
      email: 'member@example.com',
      isVerified: true,
      isRegistrationComplete: true,
      userType: UserType.user,
      profileEntity: ProfileEntity.userProfile(
        gender: 'female',
        fitnessGoal: [],
        fitnessLevel: FitnessLevel.beginner,
      ),
    );
    final profileRoute = CoachForumViewUserProfileRoute($extra: member);
    final coachApp = $coachAppRoute as ShellRoute;
    final coachShell = coachApp.routes.whereType<ShellRoute>().single;
    final forum = coachShell.routes.whereType<GoRoute>().singleWhere(
      (route) => route.path == const CoachForumRoute().location,
    );

    // Use the generated profile route with lightweight shell and forum pages.
    final router = GoRouter(
      initialLocation: const CoachForumRoute().location,
      routes: [
        ShellRoute(
          navigatorKey: coachAppNavigatorKey,
          builder: (context, state, child) => child,
          routes: [
            ShellRoute(
              navigatorKey: coachShellNavigatorKey,
              builder: (context, state, child) => child,
              routes: [
                GoRoute(
                  path: forum.path,
                  routes: forum.routes,
                  builder: (context, state) => Scaffold(
                    body: TextButton(
                      onPressed: () => profileRoute.push<void>(context),
                      child: const Text('Open member profile'),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Open member profile'));
    await tester.pumpAndSettle();

    final profile = find.byType(ForumViewUserProfileScreen);
    final screen = tester.widget<ForumViewUserProfileScreen>(profile);
    expect(screen.user, same(member));
    expect(screen.isCoach, isTrue);
    expect(
      Navigator.of(tester.element(profile)),
      coachAppNavigatorKey.currentState,
    );

    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();
    expect(profile, findsNothing);
    expect(find.text('Open member profile'), findsOneWidget);
  });
}
