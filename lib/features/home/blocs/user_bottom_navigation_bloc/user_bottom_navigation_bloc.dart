import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/features/analysis/presentation/screens/analysis_screen.dart';
import 'package:muta_app/features/diet/presentation/screens/diet_screen.dart';
import 'package:muta_app/features/forum/presentation/screens/forum_screen.dart';
import 'package:muta_app/features/home/presentation/screens/home_screen.dart';
import 'package:muta_app/features/subscription/presentation/screens/gift_subscription_screen.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_plans_screen.dart';

import '../../../subscription/presentation/screens/gift_welcome_scren.dart';

class UserBottomNavigationBloc extends Cubit<int> {
  UserBottomNavigationBloc() : super(0);

  void onTap({required BuildContext context, required int index}) {
    switch (index) {
      case 0:
        context.goNamed(HomeScreen.name);
        break;
      case 1:
        context.goNamed(DietScreen.name);
        break;
      case 2:
        context.goNamed(WorkoutPlansScreen.name);
        break;
      case 3:
        context.goNamed(ForumScreen.name);
        break;
      case 4:
        context.goNamed(AnalysisScreen.name);
        break;
      case 5:
        context.goNamed(GiftSubscriptionScreen.name);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return GiftWelcomeScreen();
            },
          ),
        );
        break;
      default:
    }
    emit(index);
  }
}
