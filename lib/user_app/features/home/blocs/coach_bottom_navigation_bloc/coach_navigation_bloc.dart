import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import 'package:muta_app/router/coach_shell_route.dart';
import 'package:muta_app/router/router.dart';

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
        const CoachForumRoute().go(context);
        break;
      case 4:
        const CoachMutaStoreRoute().go(context);
        break;
      case 5:
        const CoachUserProfileRoute().go(context);
        break;
      default:
    }

    emit(index);
  }
}
