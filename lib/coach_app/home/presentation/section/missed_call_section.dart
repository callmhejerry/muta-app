import 'package:muta_app/core/utils/app_config.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/shared_features/calls/bloc/call_bloc/call_bloc.dart';
import 'package:muta_app/shared_features/calls/bloc/call_bloc/call_bloc_state.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_history_entity.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_user_entity.dart';
import 'package:muta_app/shared_features/chat_sync/bloc/private_chat_sync_bloc/private_chat_sync_bloc.dart';
import 'package:muta_app/coach_app/home/blocs/coach_bottom_navigation_bloc/coach_navigation_bloc.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_entity.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../shared_features/calls/presentation/routes/coach_call_route.dart';
import '../../../../shared_features/calls/presentation/routes/user_call_route.dart';
import '../../../../shared_features/chats/presentation/routes/coach_chat_routes.dart';
import '../../../../shared_features/chats/presentation/routes/user_chat_routes.dart';
import '../routes/coach_home_routes.dart';

class MissedCallsSection extends StatelessWidget {
  final List<CallHistoryEntity>? missedAudioCalls;
  final CallType callType;
  final UserEntity userEntity;
  final StateStatus stateStatus;

  const MissedCallsSection({
    super.key,
    required this.missedAudioCalls,
    required this.userEntity,
    required this.callType,
    required this.stateStatus,
  });

  @override
  Widget build(BuildContext context) {
    if (stateStatus == StateStatus.loading && missedAudioCalls == null) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: Container(
                height: 129,
                width: double.infinity,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(7),
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (missedAudioCalls == null || missedAudioCalls!.isEmpty) {
      return SizedBox.shrink();
    }

    late CallUserEntity caller;
    if (missedAudioCalls!.first.receiver.userId != userEntity.id) {
      caller = missedAudioCalls!.first.receiver;
    } else {
      caller = missedAudioCalls!.first.caller;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Missed Voice Calls (${missedAudioCalls!.length})",
                style: AppText.smallText.copyWith(fontWeight: FontWeight.w600),
              ),
              InkWell(
                onTap: () {
                  (AppConfig.userType == UserType.user
                      ? const UserCallHistoryRoute().push(context)
                      : const CoachCallHistoryRoute().push(context));
                },
                child: Text(
                  "Go to Calls",
                  style: AppText.smallText.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
            ],
          ),
        ),
        Gap(8),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          margin: const EdgeInsets.symmetric(horizontal: 20.0),
          decoration: BoxDecoration(
            color: Color(0xffF5FAFF),
            borderRadius: BorderRadius.circular(7),
            border: Border.all(color: AppColors.primaryColor30),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16,
            children: [
              Row(
                spacing: 14,
                children: [
                  CircleAvatar(
                    radius: 40 / 2,
                    backgroundImage: caller.imageUrl != null
                        ? Image(
                            errorBuilder: (context, error, stackTrace) {
                              return Image.asset('assets/images/avatar.png');
                            },
                            image: CachedNetworkImageProvider(caller.imageUrl!),
                          ).image
                        : AssetImage('assets/images/avatar.png'),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 2,
                      children: [
                        Text(
                          caller.userName,
                          style: AppText.bodyBase.copyWith(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        // Text('1:53 PM, June 17', style: AppText.tinyText),
                        if (missedAudioCalls!.first.createdAt != null)
                          Text(
                            DateFormat(
                              'hh:mm a, MMM dd',
                            ).format(missedAudioCalls!.first.createdAt!),
                            style: AppText.tinyText,
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              Row(
                spacing: 11,
                children: [
                  Expanded(
                    child: AppSecondaryButton(
                      height: 32,
                      onTap: () {
                        final callBloc = context.read<CallBloc>();
                        if (callType == CallType.audio) {
                          callBloc.makeVoiceCall(
                            callRecipient: CallUserEntity(
                              userId: caller.userId,
                              userName: caller.userName,
                              imageUrl: caller.imageUrl,
                            ),
                          );
                          (AppConfig.userType == UserType.user
                              ? const UserVoiceCallRoute().push(context)
                              : const CoachVoiceCallRoute().push(context));
                        } else {
                          callBloc.makeVideoCall(
                            callRecipient: CallUserEntity(
                              userId: caller.userId,
                              userName: caller.userName,
                              imageUrl: caller.imageUrl,
                            ),
                          );
                          (AppConfig.userType == UserType.user
                              ? const UserVideoCallRoute().push(context)
                              : const CoachVideoCallRoute().push(context));
                        }
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 5,
                        children: [
                          Text(
                            'Call back',
                            style: AppText.tinyText.copyWith(
                              color: AppColors.primaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SvgPicture.asset(
                            'assets/svgs/call-filled.svg',
                            height: 12,
                            width: 12,
                            colorFilter: ColorFilter.mode(
                              AppColors.primaryColor,
                              BlendMode.srcIn,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: AppSecondaryButton(
                      height: 32,
                      onTap: () {
                        final chatBloc = context.read<PrivateChatSyncBloc>();

                        final chatState = chatBloc.state;
                        try {
                          final chat = chatState.privateChats.values.firstWhere(
                            (chat) => chat.receiver.id == caller.userId,
                          );
                          (AppConfig.userType == UserType.user
                              ? UserChatRoute(chatId: chat.chatId).push(context)
                              : CoachChatRoute(
                                  chatId: chat.chatId,
                                ).push(context));
                        } catch (e) {
                          context.read<CoachNavigationBloc>().onTap(
                            context: context,
                            index: 1,
                          );
                        }
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 5,
                        children: [
                          Text(
                            'Chat',
                            style: AppText.tinyText.copyWith(
                              color: AppColors.primaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SvgPicture.asset(
                            'assets/svgs/chat-active.svg',
                            height: 12,
                            width: 12,
                            colorFilter: ColorFilter.mode(
                              AppColors.primaryColor,
                              BlendMode.srcIn,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
