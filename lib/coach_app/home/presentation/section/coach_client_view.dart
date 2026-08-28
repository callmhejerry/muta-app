import 'package:muta_app/core/utils/app_config.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/shared_features/chat_sync/bloc/private_chat_sync_bloc/private_chat_sync_bloc.dart';
import 'package:muta_app/shared_features/chat_sync/bloc/private_chat_sync_bloc/private_chat_sync_bloc_state.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_profile_entity.dart';

import '../../../../core/utils/get_bmi_pointer_position.dart';
import '../../../../shared_features/chat_sync/bloc/private_chat_sync_bloc/private_chat_sync_bloc_event.dart';

import '../../../../shared_features/chats/presentation/routes/coach_chat_routes.dart';
import '../../../../shared_features/chats/presentation/routes/user_chat_routes.dart';

class CoachClientView extends StatelessWidget {
  const CoachClientView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PrivateChatSyncBloc, PrivateChatSyncBlocState>(
      builder: (context, state) {
        if (state.privateChatSyncStatus == StateStatus.loading &&
            state.privateChats.isEmpty) {
          return const Center(child: CircularProgressIndicator());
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
          return ListView.builder(
            padding: .zero,
            itemBuilder: (context, index) {
              final chat = chats[index];
              final user = chat.receiver;

              final UserProfileEntity? profile =
                  user.profileEntity is UserProfileEntity
                  ? user.profileEntity as UserProfileEntity
                  : null;

              return InkWell(
                onTap: () {
                  (AppConfig.userType == UserType.user
                      ? UserChatRoute(chatId: chat.chatId).push(context)
                      : CoachChatRoute(chatId: chat.chatId).push(context));
                },
                child: Container(
                  padding: .symmetric(horizontal: 20, vertical: 14),
                  child: Row(
                    crossAxisAlignment: .start,
                    spacing: 18,
                    children: [
                      CircleAvatar(
                        radius: 44 / 2,
                        backgroundImage: chat.receiver.image?.imageUrl != null
                            ? Image(
                                image: CachedNetworkImageProvider(
                                  chat.receiver.image!.imageUrl!,
                                ),
                                errorBuilder: (context, error, stackTrace) =>
                                    Image.asset('assets/images/avatar.png'),
                              ).image
                            : AssetImage('assets/images/avatar.png'),
                      ),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: .start,
                          children: [
                            Text(
                              "${user.firstName ?? 'User'} ${user.lastName ?? ''}",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: .w600,
                                color: Colors.black,
                              ),
                            ),
                            if (profile != null) ...[
                              Gap(3),
                              Text(
                                "${profile.bmi() != null ? "BMI: ${profile.bmi()} (${getBMIPointerPosition(double.parse(profile.bmi()!)).status}), " : ""}${profile.gender}, ${profile.age}",
                                style: AppText.tinyText.copyWith(
                                  color: AppColors.neutrals,
                                ),
                              ),
                            ],
                            Gap(11),
                            Text(
                              "Last interacted ${chat.latestMessageCreatedAt != null ? ",${DateFormat("dd/MM/y").format(chat.latestMessageCreatedAt!)}" : ""} ",
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },

            itemCount: state.privateChats.values.length,
          );
        } else if (chats.isEmpty) {
          return Center(child: Text("No clients yet", textAlign: .center));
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
                    final privateChatSyncBloc = context
                        .read<PrivateChatSyncBloc>();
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
    );
  }
}
