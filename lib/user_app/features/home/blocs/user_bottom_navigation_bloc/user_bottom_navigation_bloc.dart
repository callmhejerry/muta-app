import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../shared_features/forum/presentation/routes/user_forum_route.dart';
import '../../../diet/presentation/routes/diet_route.dart';
import '../../../../../shared_features/muta_store/presentation/routes/muta_store_routes.dart';
import '../../../subscription/presentation/routes/subscription_route.dart';
import '../../../workout_plans/presentation/routes/workout_route.dart';

import '../../presentation/route/home_route.dart';

class UserBottomNavigationBloc extends Cubit<int> {
  UserBottomNavigationBloc() : super(0);

  void onTap({required BuildContext context, required int index}) {
    switch (index) {
      case 0:
        const HomeRoute().go(context);
        break;
      case 1:
        const DietRoute().go(context);
        break;
      case 2:
        const WorkoutRoute().go(context);
        break;
      case 3:
        const ForumRoute().go(context);
        break;
      case 4:
        const MutaStoreRoute().go(context);
        break;
      case 5:
        // #15: the intro page is now shown only to first-time gifters, by
        // GiftSubscriptionScreen itself, instead of every time.
        const GiftSubscriptionRoute().go(context);
        break;
      default:
    }
    emit(index);
  }
}
