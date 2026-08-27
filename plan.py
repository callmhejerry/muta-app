import os

with open('implementation_plan.md', 'w') as f:
    f.write("""# Restructure Application for Multi-User Architecture

We will implement the `multi_user_architecture` pattern across the app to ensure that each user type (User vs Coach) has its own dependency scope and distinct routing hierarchy. This avoids polluting the global context with Blocs that are only relevant to one user type, improving performance, scoping, and maintainability.

## User Review Required

> [!IMPORTANT]  
> We will create two new "Dependency Shell Routes" (`UserDependencyRoute` and `CoachDependencyRoute`). All user-specific routes will be nested under `UserDependencyRoute` and all coach-specific routes will be nested under `CoachDependencyRoute`.
> Currently, many routes (e.g. `ViewWorkoutPlansRoute`, `DietDetailsRoute`) and route modules (e.g. `userProfileRoutes`, `subscriptionRoutes`) are defined at the top-level of `AppRouter`. These will be moved into the appropriate dependency shell routes. 
> Please review the categorization of Shared vs User vs Coach Blocs below to ensure they are scoped correctly.

## Proposed Changes

### 1. `lib/router/user_dependency_route.dart` [NEW]
Create a new `UserDependencyRouteData` (TypedShellRoute) that wraps its `navigator` child in a `MultiBlocProvider`.
- It will include all user-specific Blocs that were previously in `lib/shared/bloc_providers.dart` (e.g. `HomeBloc`, `HealthNuggetBloc`, `WeeklyChallengeBloc`, `DailyChallengeBloc`, `RecommendDietBloc`, `RecommendedWorkoutPlansBloc`, `UserBottomNavigationBloc`, `DietScreenBloc`, `WorkoutScreenBloc`, `PaymentSubscriptionBloc`, `ManageSubcriptionBloc`, `RecommendDietPlanBloc`, `RecommendWorkoutBloc`, `NotificationReminderBloc`).
- The `routes` array will contain:
  - The existing `UserShellRouteData` (which provides the bottom nav `UserAppShell`).
  - Top-level user routes: `DailyChallengeRoute`, `WeeklyChallengeRoute`, `ViewWorkoutPlansRoute`, `DietDetailsRoute`, `WorkoutDetailsRoute`, `WorkoutCategoryRoute`, `DietCategoryRoute`, `ViewAllDietRoute`, `ViewRecommendedDietplanRoute`, `ViewRecommededWorkoutPlanRoute`.
  - `userProfileRoutes`
  - `subscriptionRoutes`

### 2. `lib/router/coach_dependency_route.dart` [NEW]
Create a new `CoachDependencyRouteData` (TypedShellRoute) that wraps its `navigator` child in a `MultiBlocProvider`.
- It will include all coach-specific Blocs: `CoachNavigationBloc`, `CoachOverviewBloc`, `CoachPerformanceBloc`, `CoachStatsBloc`, `CoachRecommendedDietPlanBloc`, `CoachRecommendedWorkoutPlanBloc`.
- The `routes` array will contain:
  - The existing `CoachShellRouteData` (which provides the bottom nav `CoachAppShell`).
  - Any coach-specific top-level routes (e.g., Coach Profile settings, coach verification).

### 3. `lib/shared/bloc_providers.dart` [MODIFY]
- Remove the user-specific and coach-specific Blocs.
- Keep ONLY shared global Blocs: `CallBloc`, `ForumSyncBloc`, `PrivateChatSyncBloc`, `ChatListBloc`, `ForumBloc`, `MutaStoreBloc`, `OrderBloc`, `CartBloc`, `FavoriteProductBloc`, `CustomerSupportBloc`, `NotificationBloc`. (If any of these can be scoped, we can further refine them).

### 4. `lib/router/router.dart` [MODIFY]
- Update the main `AppRouter` configuration to only include:
  - Shared public routes: `$splashRoute`, `authRoutes`, `onboardingRoutes`.
  - Scoped Branches: `$userDependencyRouteData`, `$coachDependencyRouteData`.
  - Shared authenticated routes (e.g. `NotificationRoute`, `ChatListRootRoute`, `ChatRootRoute`, `VoiceCallRoute`, `VideoCallRoute`, `CallHistoryRootRoute`, `CoachProfileRootRoute`).

### 5. `lib/router/redirect.dart` [MODIFY]
- Ensure the authentication redirection heavily branches on `userType` exactly as specified in the skill, safely routing the user to the root of their respective dependency route upon login.

### 6. `lib/router/user_shell_route.dart` & `lib/router/coach_shell_route.dart` [MODIFY]
- Remove their top-level `@TypedShellRoute` annotations if they are going to be nested, OR update them to be nested routes under the new dependency routes. GoRouter Builder supports nested typed routes by declaring the parent route correctly.

## Verification Plan

### Automated Checks
- Run `dart run build_runner build -d` to generate the updated typed router configurations.
- Verify `flutter analyze` passes.
- Run `flutter test` to ensure existing tests aren't broken by DI scoping changes.

### Manual Verification
- Log in as a User, verify home screen loads and features (Diet, Workout) can access their required Blocs.
- Log in as a Coach, verify coach dashboard loads and coach features work.
- Verify that bottom navigation isn't accidentally shown on full-screen pages like Details screens.
""")

print("Implementation plan written.")
