import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/features/subscription/bloc/get_subscription_bloc/get_subscription_bloc.dart';
import 'package:muta_app/features/subscription/entities/subscription_plan_entity.dart';
import 'package:muta_app/features/subscription/presentation/screens/manage_subscription_screen.dart';
import 'package:muta_app/features/subscription/presentation/screens/muta_features_screens.dart';
import 'package:muta_app/features/subscription/presentation/screens/premuim_notice_screen.dart';
import 'package:muta_app/features/subscription/presentation/screens/select_coach_screen.dart';
import 'package:muta_app/features/subscription/presentation/screens/subscription_payment_confirmed_screen.dart';
import 'package:muta_app/locator.dart';

import '../bloc/select_coach_bloc/select_coach_bloc.dart';
import '../bloc/select_coach_bloc/select_coach_bloc_event.dart';

abstract class SubscriptionRoute {
  static final route = GoRoute(
    path: PremuimNoticeScreen.path,
    name: PremuimNoticeScreen.name,
    builder: (context, state) {
      return MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                GetSubscriptionBloc(subscriptionRepository: sl()),
          ),
        ],
        child: PremuimNoticeScreen(),
      );
    },
    routes: [
      GoRoute(
        path: MutaFeaturesScreens.path,
        name: MutaFeaturesScreens.name,
        builder: (context, state) {
          final subcriptionPlan = SubscriptionPlanEntity.fromJson(
            state.extra as Map<String, dynamic>,
          );
          return MutaFeaturesScreens(subscriptionPlanEntity: subcriptionPlan);
        },
      ),
      GoRoute(
        path: SubscriptionPaymentConfirmedScreen.path,
        name: SubscriptionPaymentConfirmedScreen.name,
        builder: (context, state) {
          final query = state.uri.queryParameters;
          final String amount = query['amount']!;
          final String duration = query['duration']!;
          final String? isGift = query['isGift'];
          final String? paystackReference = query['paystackReference'];
          final recipientEmail = query['recipientEmail'];

          return SubscriptionPaymentConfirmedScreen(
            amount: amount,
            duration: duration,
            paystackReference: paystackReference,
            isGift: isGift == null || isGift == "false" ? false : true,
            recipientEmail: recipientEmail,
          );
        },
      ),
      GoRoute(
        path: ManageSubscriptionScreen.path,
        name: ManageSubscriptionScreen.name,
        builder: (context, state) {
          return ManageSubscriptionScreen();
        },
      ),

      GoRoute(
        path: SelectCoachScreen.path,
        name: SelectCoachScreen.name,
        builder: (context, state) {
          final email = state.uri.queryParameters['email'];
          return BlocProvider(
            create: (context) =>
                SelectCoachBloc(subscriptionRepository: sl())
                  ..add(SelectCoachLoadInitialCoaches()),
            child: SelectCoachScreen(email: email),
          );
        },
      ),
    ],
  );
}
