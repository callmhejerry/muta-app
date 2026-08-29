import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/shared_features/chat_sync/bloc/forum_sync_bloc/forum_sync_bloc.dart';
import 'package:muta_app/shared_features/chat_sync/bloc/forum_sync_bloc/forum_sync_bloc_event.dart';
import 'package:muta_app/shared_features/chat_sync/bloc/forum_sync_bloc/forum_sync_bloc_state.dart';
import 'package:muta_app/shared_features/forum/bloc/forum_bloc/forum_state.dart';
import 'package:muta_app/shared_features/forum/bloc/forum_search_bloc/forum_search_bloc.dart';
import 'package:muta_app/shared_features/forum/presentation/screens/forum_search_screen.dart';
import 'package:muta_app/shared_features/forum/presentation/widgets/forum_tab.dart';
import 'package:muta_app/shared_features/forum/presentation/widgets/message_group_widget.dart';
import 'package:muta_app/shared_features/forum/presentation/widgets/message_input_widget.dart';
import 'package:muta_app/locator.dart';
import 'package:muta_app/core/router/router.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../user_app/features/subscription/bloc/manage_subcription_bloc/manage_subcription_bloc.dart';
import '../../../../user_app/features/subscription/bloc/manage_subcription_bloc/manage_subscription_bloc_state.dart';
import '../../../chats/presentation/routes/coach_chat_routes.dart';
import '../../../chats/presentation/routes/user_chat_routes.dart';

class ForumScreen extends StatefulWidget {
  static const coachPath = '/coach-forum';
  const ForumScreen({super.key});

  @override
  State<ForumScreen> createState() => _ForumScreenState();
}

class _ForumScreenState extends State<ForumScreen> {
  late final FocusNode messageFocusNode;
  late final TextEditingController messageController;
  late final ScrollController scrollController;
  // final bool _isNearBottom = true;
  double _previousOffset = 0;

  late final ForumSyncBloc forumSyncBloc;

  @override
  void initState() {
    super.initState();
    messageController = TextEditingController();
    messageFocusNode = FocusNode();
    messageFocusNode.addListener(() {
      debugPrint("MessageBox has focus ${messageFocusNode.hasPrimaryFocus}");
    });
    scrollController = ScrollController();
    scrollController.addListener(_onScroll);
    forumSyncBloc = context.read<ForumSyncBloc>();

    forumSyncBloc.add(ForumSyncBlocEventIsInChatView(isInChatView: true));
  }

  @override
  void dispose() {
    messageFocusNode.dispose();
    scrollController.dispose();
    forumSyncBloc.add(ForumSyncBlocEventIsInChatView(isInChatView: false));
    super.dispose();
  }

  // void _onScroll() {
  //   if (scrollController.hasClients) {
  //     final isNearBottom = scrollController.offset <= 100;
  //     if (_isNearBottom != isNearBottom) {
  //       setState(() {
  //         _isNearBottom = isNearBottom;
  //       });
  //     }

  //     // Load older messages when scrolled to top
  //     if (scrollController.position.pixels ==
  //         scrollController.position.maxScrollExtent) {
  //       context.read<ForumSyncBloc>().add(ForumLoadOlderMessages());
  //     }
  //   }
  // }

  void _onScroll() {
    final currentOffset = scrollController.offset;
    final maxScroll = scrollController.position.maxScrollExtent;

    // Scroll direction check: only continue if scrolling **down**
    final isScrollingDown = currentOffset > _previousOffset;
    _previousOffset = currentOffset;

    // Scroll percentage
    final scrollPercentage = currentOffset / maxScroll;

    if (isScrollingDown && scrollPercentage >= 0.75) {
      _onReachedEightyFivePercent();
    }
  }

  void _onReachedEightyFivePercent() {
    context.read<ForumSyncBloc>().add(ForumSyncBlocEventFetchOlderMessage());
  }

  void _sendMessage() {
    if (messageController.text.trim().isNotEmpty) {
      context.read<ForumSyncBloc>().add(
        ForumSyncBlocEventSendMessage(message: messageController.text.trim()),
      );
      messageController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // floatingActionButton: ListenableBuilder(
      //   listenable: messageFocusNode,
      //   builder: (context, _) {
      //     if (messageFocusNode.hasPrimaryFocus) {
      //       return SizedBox.shrink();
      //     }
      //     return FloatingActionButton(
      //       shape: CircleBorder(),
      //       backgroundColor: AppColors.primaryColor,
      //       onPressed: () {
      //         if (!messageFocusNode.hasFocus) {
      //           FocusManager.instance.primaryFocus?.requestFocus(
      //             messageFocusNode,
      //           );
      //         }
      //       },
      //       child: Icon(Icons.keyboard_outlined, color: Color(0xffD0E5FD)),
      //     );
      //   },
      // ),
      appBar: AppBar(
        title: Text('Forum'),
        actions: [
          if (AppConfig.userType == UserType.user)
            BlocBuilder<ManageSubcriptionBloc, ManageSubscriptionBlocState>(
              builder: (context, state) {
                if (state.activeSubscriptionPlanEntity != null) {
                  return InkWell(
                    onTap: () {
                      (AppConfig.userType == UserType.user
                          ? const UserChatListRoute().push(context)
                          : const CoachChatListRoute().push(context));
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xffE5E7F3),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Row(
                        spacing: 6,
                        children: [
                          Text(
                            "Talk to a Coach",
                            style: AppText.tinyText.copyWith(
                              color: Colors.black,
                              fontWeight: .w600,
                            ),
                          ),
                          SvgPicture.asset(
                            'assets/svgs/people-group.svg',
                            height: 16,
                            width: 16,
                          ),
                        ],
                      ),
                    ),
                  );
                }
                return SizedBox.shrink();
              },
            ),
          Gap(20),
          BlocBuilder<ForumSyncBloc, ForumSyncBlocState>(
            builder: (context, state) {
              if (state.forumChatEntity?.id != null) {
                return InkWell(
                  onTap: () {
                    Navigator.of(
                      AppRouter.rootNavigatorKey.currentContext!,
                    ).push(
                      MaterialPageRoute(
                        builder: (context) {
                          return BlocProvider(
                            create: (context) =>
                                ForumSearchBloc(forumRepository: sl()),
                            child: ForumSearchScreen(
                              roomId: state.forumChatEntity!.id,
                            ),
                          );
                        },
                      ),
                    );
                  },
                  child: SvgPicture.asset('assets/svgs/search.svg'),
                );
              }
              return SizedBox.shrink();
            },
          ),
          Gap(20),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 69 + 27,
            child: Stack(
              children: [
                Positioned(
                  left: 0,
                  right: 0,
                  height: 69,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        'assets/images/store-image.jpg',
                        fit: BoxFit.cover,
                      ),
                      ColoredBox(
                        color: Color(0xff00397b).withValues(alpha: .5),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: 21,
                  child: Container(
                    height: 75,
                    width: 75,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: AssetImage('assets/images/muta-bg.png'),
                      ),
                      border: Border.all(width: 2, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: BlocBuilder<ForumSyncBloc, ForumSyncBlocState>(
              builder: (context, state) {
                if (state.chatMessageStatus == StateStatus.loading &&
                    state.groupedMessages.isEmpty) {
                  return const _ForumMessagesLoadingSkeleton();
                }
                if (state.chatMessageStatus == StateStatus.error) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          state.errorMessage ?? "Opps something went wrong",
                          textAlign: TextAlign.center,
                        ),
                        ElevatedButton(
                          onPressed: () {
                            final forumSyncBloc = context.read<ForumSyncBloc>();
                            if (state.forumChatEntity == null) {
                              forumSyncBloc.add(
                                ForumSyncBlocEventSyncForumChat(),
                              );
                            } else {
                              forumSyncBloc.add(
                                ForumSyncBlocEventFetchChatMessages(
                                  forumChatId: state.forumChatEntity!.id,
                                ),
                              );
                            }
                          },
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }

                if (state.groupedMessages.isNotEmpty) {
                  return Padding(
                    padding: EdgeInsetsGeometry.only(left: 20, right: 20),
                    child: GestureDetector(
                      onTap: () {
                        FocusManager.instance.primaryFocus?.unfocus();
                      },
                      child: ListView.separated(
                        controller: scrollController,
                        reverse: true,
                        itemBuilder: (context, index) {
                          if (index < state.groupedMessages.length) {
                            final group = state.groupedMessages.toList()[index];
                            return MessageGroup(
                              groupedMessages: group,
                              onLike: (message) =>
                                  context.read<ForumSyncBloc>().add(
                                    ForumSyncBlocEventToggleLikeMessage(
                                      message: message,
                                    ),
                                  ),
                            );
                          }

                          if (state.chatMessageStatus == StateStatus.success &&
                              state.isFetchingOlderMessage) {
                            return Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Center(
                                child: Shimmer.fromColors(
                                  baseColor: Colors.grey.shade300,
                                  highlightColor: Colors.grey.shade100,
                                  child: Container(
                                    height: 24,
                                    width: 24,
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade300,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }

                          return null;
                        },
                        separatorBuilder: (context, index) => const Gap(24),
                        itemCount:
                            state.groupedMessages.length +
                            ((state.stateStatus == StateStatus.success &&
                                    state.isFetchingOlderMessage)
                                ? 1
                                : 0),
                      ),
                    ),
                  );
                }

                if (state.groupedMessages.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Chat is Empty", style: AppText.bodyBase),
                        Text(
                          "Be the one to break the ice",
                          style: AppText.smallText.copyWith(
                            color: AppColors.neutrals,
                          ),
                        ),
                        Gap(10),
                        InkWell(
                          onTap: () {
                            context.read<ForumSyncBloc>().add(
                              ForumSyncBlocEventSendMessage(
                                message: "Hey everyone! 👋🏽",
                              ),
                            );
                          },
                          child: Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.primaryColor30.withValues(
                                alpha: .4,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              "Hey everyone! 👋🏽",
                              style: AppText.smallText.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        Gap(10),
                        InkWell(
                          onTap: () {
                            context.read<ForumSyncBloc>().add(
                              ForumSyncBlocEventSendMessage(
                                message: "Who is at the gym 🏋",
                              ),
                            );
                          },
                          child: Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.primaryColor30.withValues(
                                alpha: .4,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              "Who is at the gym 🏋",
                              style: AppText.smallText.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          ),

          MessageInput(
            messageController: messageController,
            messageFocusNode: messageFocusNode,
            onSend: _sendMessage,
            isLoading: context.select<ForumSyncBloc, bool>(
              (bloc) =>
                  bloc.state is ForumLoaded &&
                  (bloc.state as ForumLoaded).isSendingMessage,
            ),
          ),
        ],
      ),
    );
  }
}

class _ForumMessagesLoadingSkeleton extends StatelessWidget {
  const _ForumMessagesLoadingSkeleton();

  @override
  Widget build(BuildContext context) {
    final baseColor = Colors.grey.shade300;
    final highlightColor = Colors.grey.shade100;
    final bubbleHeights = [48.0, 56.0, 52.0, 44.0, 60.0];
    final bubbleWidths = [0.72, 0.56, 0.68, 0.6, 0.8];

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      itemCount: bubbleHeights.length,
      separatorBuilder: (_, __) => const Gap(24),
      itemBuilder: (context, index) {
        final isSender = index.isEven;
        final height = bubbleHeights[index % bubbleHeights.length];
        final widthFactor = bubbleWidths[index % bubbleWidths.length];

        return Align(
          alignment: isSender ? Alignment.centerRight : Alignment.centerLeft,
          child: FractionallySizedBox(
            widthFactor: widthFactor,
            child: Shimmer.fromColors(
              baseColor: baseColor,
              highlightColor: highlightColor,
              child: Container(
                height: height,
                decoration: BoxDecoration(
                  color: baseColor,
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class ForumTabBarPersitentHeaderDelegate
    extends SliverPersistentHeaderDelegate {
  final ForumTabBar forumTabBar;
  const ForumTabBarPersitentHeaderDelegate({required this.forumTabBar});

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(vertical: 4),
      child: forumTabBar,
    );
  }

  @override
  double get maxExtent => 34 + 8;

  @override
  double get minExtent => 34 + 8;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}
