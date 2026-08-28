import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/coach_app/home/presentation/routes/coach_home_routes.dart';
import 'package:muta_app/shared_features/muta_store/presentation/routes/coach_muta_store_route.dart';

import '../../../../shared_features/chats/presentation/routes/coach_chat_routes.dart';
import '../../../../shared_features/forum/presentation/routes/coach_forum_route.dart';
import '../../../profile/presentation/routes/coach_profile_routes.dart';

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
