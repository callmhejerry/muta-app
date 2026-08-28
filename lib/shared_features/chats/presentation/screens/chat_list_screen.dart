import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/client/web_socket_client.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/shared_features/chat_sync/bloc/private_chat_sync_bloc/private_chat_sync_bloc.dart';
import 'package:muta_app/shared_features/chat_sync/bloc/private_chat_sync_bloc/private_chat_sync_bloc_event.dart';
import 'package:muta_app/shared_features/chat_sync/bloc/private_chat_sync_bloc/private_chat_sync_bloc_state.dart';
import 'package:muta_app/shared_features/chats/bloc/chat_list_search_bloc/chat_list_search_bloc.dart';
import 'package:muta_app/shared_features/chats/presentation/screens/chat_search_screen.dart';
import 'package:muta_app/shared_features/chats/presentation/widgets/chat_list_tile.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../coach_app/home/presentation/routes/coach_home_routes.dart';
import '../../../../locator.dart';

import '../../../calls/presentation/routes/user_call_route.dart';

class ChatListScreen extends StatefulWidget {
  final bool showBackArrow;

  const ChatListScreen({super.key, this.showBackArrow = true});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  late final PrivateChatSyncBloc privateChatSyncBloc;

  @override
  void initState() {
    super.initState();
    privateChatSyncBloc = context.read<PrivateChatSyncBloc>();
    if (privateChatSyncBloc.state.privateChatSyncStatus ==
            StateStatus.initial ||
        (privateChatSyncBloc.state.privateChatSyncStatus ==
                StateStatus.success ||
            privateChatSyncBloc.state.privateChats.isEmpty)) {
      privateChatSyncBloc.add(PrivateChatSyncBlocEventSyncPrivateChat());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: StreamBuilder(
          initialData: sl<WebSocketClient>().connectionState,
          stream: sl<WebSocketClient>().websocketConnectionStateStream,
          builder: (context, asyncSnapshot) {
            switch (asyncSnapshot.data) {
              case WebsocketConnectionState.connecting:
              case WebsocketConnectionState.reconnecting:
                return Row(
                  spacing: 8,
                  children: [
                    SpinKitFadingCircle(
                      color: AppColors.primaryColor,
                      size: 18,
                    ),
                    Text("Connecting...", style: AppText.smallText),
                  ],
                );
              default:
                return Text("Chats");
            }
          },
        ),
        actionsPadding: EdgeInsets.symmetric(horizontal: 16),
        actions: [
          BlocBuilder<PrivateChatSyncBloc, PrivateChatSyncBlocState>(
            builder: (context, state) {
              return Visibility(
                visible: state.privateChats.isNotEmpty,
                child: IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return BlocProvider(
                            create: (context) => ChatListSearchBloc(
                              allChats: state.privateChats.values.toList(),
                            ),
                            child: ChatSearchScreen(),
                          );
                        },
                      ),
                    );
                  },
                  icon: SvgPicture.asset('assets/svgs/search.svg'),
                ),
              );
            },
          ),
          IconButton(
            onPressed: () {
              if (AppConfig.userType == UserType.coach) {
                const CoachCallHistoryRoute().push(context);
                return;
              }
              (AppConfig.userType == UserType.user
                  ? const UserCallHistoryRoute().push(context)
                  : const CoachCallHistoryRoute().push(context));
            },
            icon: SvgPicture.asset('assets/svgs/call.svg'),
          ),
        ],
        leading: widget.showBackArrow
            ? IconButton(
                onPressed: () {
                  context.pop();
                },
                icon: Icon(Icons.arrow_back),
              )
            : null,
      ),
      body: BlocBuilder<PrivateChatSyncBloc, PrivateChatSyncBlocState>(
        builder: (context, state) {
          if (state.privateChatSyncStatus == StateStatus.loading &&
              state.privateChats.isEmpty) {
            return const _ChatListLoadingSkeleton();
          }
          final chats = state.privateChats.values.toList()
            ..sort((a, b) {
              final aTime =
                  a.latestMessageCreatedAt ??
                  DateTime.fromMillisecondsSinceEpoch(0);
              final bTime =
                  b.latestMessageCreatedAt ??
                  DateTime.fromMillisecondsSinceEpoch(0);
              return bTime.compareTo(aTime);
            });

          if (chats.isNotEmpty) {
            return ListView.separated(
              itemBuilder: (context, index) {
                final chat = chats[index];
                return ChatListTile(chat: chat);
              },
              separatorBuilder: (context, index) => Gap(10),
              itemCount: state.privateChats.values.length,
            );
          } else if (chats.isEmpty) {
            return Center(child: Text('No chats yet'));
          }

          if (state.privateChatSyncStatus == StateStatus.error) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    state.errorMessage ?? 'Opps something went wrong',
                    textAlign: TextAlign.center,
                  ),
                  FilledButton(
                    onPressed: () {
                      privateChatSyncBloc.add(
                        PrivateChatSyncBlocEventSyncPrivateChat(),
                      );
                    },
                    child: Text('Try again'),
                  ),
                ],
              ),
            );
          }

          return SizedBox.shrink();
        },
      ),
    );
  }
}

class _ChatListLoadingSkeleton extends StatelessWidget {
  const _ChatListLoadingSkeleton();

  @override
  Widget build(BuildContext context) {
    final baseColor = Colors.grey.shade300;
    final highlightColor = Colors.grey.shade100;

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      itemCount: 8,
      separatorBuilder: (_, __) => const Gap(10),
      itemBuilder: (_, __) {
        return Shimmer.fromColors(
          baseColor: baseColor,
          highlightColor: highlightColor,
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
              ),
              const Gap(16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 14,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    const Gap(8),
                    FractionallySizedBox(
                      widthFactor: 0.7,
                      child: Container(
                        height: 12,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
