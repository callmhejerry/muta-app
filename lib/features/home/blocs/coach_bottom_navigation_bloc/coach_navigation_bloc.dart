import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/features/forum/presentation/screens/forum_screen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/coach_profile_screen.dart';


import 'package:muta_app/router/coach_shell_route.dart';

class CoachNavigationBloc extends Cubit<int> {
  CoachNavigationBloc() : super(0);

  void onTap({required BuildContext context, required int index}) {
    switch (index) {
      case 0:
        const CoachOverviewRoute().go(context);
        break;
      case 1:
        const CoachChatListRoute().go(context);
        break;
      case 2:
        const CoachCallHistoryRoute().go(context);
        break;
      case 3:
        context.goNamed(ForumScreen.coachName);
        break;
      case 4:
        const CoachMutaStoreRoute().go(context);
        break;
      case 5:
        context.goNamed(CoachUserProfileScreen.name);
        break;
      default:
    }

    emit(index);
  }
}
