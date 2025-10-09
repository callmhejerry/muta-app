import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/features/forum/bloc/forum_bloc/forum_bloc.dart';
import 'package:muta_app/features/forum/presentation/widgets/message_group_widget.dart';

import '../../bloc/forum_bloc/forum_event.dart';
import '../../bloc/forum_bloc/forum_state.dart';

class ForumChatRoomPage extends StatelessWidget {
  final ForumLoaded loadedState;

  const ForumChatRoomPage({super.key, required this.loadedState});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) {
        if (index < loadedState.groupedMessages.length) {
          final group = loadedState.groupedMessages.reversed.toList()[index];
          return MessageGroup(
            groupedMessages: group,
            onLike:
                (message) => context.read<ForumBloc>().add(
                  ForumToggleLike(message: message),
                ),
          );
        }

        if (loadedState.isLoadingOlder) {
          return const Padding(
            padding: EdgeInsets.all(16.0),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        return null;
      },
      separatorBuilder: (context, index) => Gap(24),
      itemCount:
          loadedState.groupedMessages.length +
          (loadedState.isLoadingOlder ? 1 : 0),
    );
  }
}
