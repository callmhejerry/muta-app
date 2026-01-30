import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/features/calls/presentation/screens/call_history_screen.dart';
import 'package:muta_app/features/chats/presentation/screens/chat_list_screen.dart';
import 'package:muta_app/features/forum/presentation/screens/forum_screen.dart';
import 'package:muta_app/features/home/presentation/screens/coach_overview_screen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/coach_profile_screen.dart';

import '../../../muta_store/presentation/screen/muta_store_screen.dart';

class CoachNavigationBloc extends Cubit<int> {
  CoachNavigationBloc() : super(0);

  void onTap({required BuildContext context, required int index}) {
    switch (index) {
      case 0:
        context.goNamed(CoachOverviewScreen.name);
        break;
      case 1:
        context.goNamed(ChatListScreen.coachName);
        break;
      case 2:
        context.goNamed(CallHistoryScreen.coachName);
        break;
      case 3:
        context.goNamed(ForumScreen.coachName);
        break;
      case 4:
        context.goNamed(MutaStoreScreen.coachName);
        break;
      case 5:
        context.goNamed(CoachUserProfileScreen.name);
        break;
      default:
    }

    emit(index);
  }
}
