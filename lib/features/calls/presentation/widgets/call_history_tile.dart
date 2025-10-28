import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/utils/datetime_extention.dart';
import 'package:muta_app/features/calls/bloc/call_bloc/call_bloc.dart';
import 'package:muta_app/features/calls/domain/entity/call_entity.dart';
import 'package:muta_app/features/calls/domain/entity/call_history_entity.dart';
import 'package:muta_app/features/calls/domain/entity/call_user_entity.dart';
import 'package:muta_app/features/calls/presentation/screens/video_call_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/voice_call_screen.dart';

class CallHistoryTile extends StatelessWidget {
  final CallHistoryEntity callHistoryEntity;
  final CallUserEntity caller;
  const CallHistoryTile({
    super.key,
    required this.callHistoryEntity,
    required this.caller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      color: callHistoryEntity.hasRead ? null : Color(0xffEFF7FF),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,

            backgroundImage:
                caller.imageUrl != null
                    ? Image(
                      image: CachedNetworkImageProvider(caller.imageUrl!),
                      errorBuilder: (context, error, stackTrace) {
                        return Image.asset('assets/images/avatar.png');
                      },
                    ).image
                    : AssetImage('assets/images/avatar.png'),
          ),
          Gap(14),
          Expanded(
            child: Column(
              children: [
                Text(
                  caller.userName,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                ),
                Row(
                  children: [
                    switch (callHistoryEntity.callStatus) {
                      CallStatus.missed => SvgPicture.asset(
                        'assets/svgs/missed.svg',
                      ),
                      CallStatus.outgoing => SvgPicture.asset(
                        'assets/svgs/out-going.svg',
                      ),
                      CallStatus.incoming => SvgPicture.asset(
                        'assets/svgs/in-coming.svg',
                      ),
                      _ => SvgPicture.asset('assets/svgs/missed.svg'),
                    },
                    Gap(5),
                    Text(
                      callHistoryEntity.createdAt
                              ?.formatDateWithTodayLabelAndTime() ??
                          "",
                    ),
                  ],
                ),
              ],
            ),
          ),
          Gap(10),
          Row(
            spacing: 15,
            children: [
              InkWell(
                onTap: () {
                  final callBloc = context.read<CallBloc>();
                  callBloc.makeVoiceCall(
                    callRecipient: CallUserEntity(
                      agoraUid: null,
                      userId: caller.userId,
                      userName: caller.userName,
                      imageUrl: caller.imageUrl,
                    ),
                  );
                  context.pushNamed(VoiceCallScreen.name);
                },
                child: SvgPicture.asset('assets/svgs/call.svg'),
              ),
              InkWell(
                onTap: () {
                  final callBloc = context.read<CallBloc>();
                  callBloc.makeVideoCall(
                    callRecipient: CallUserEntity(
                      agoraUid: null,
                      userId: caller.userId,
                      userName: caller.userName,
                      imageUrl: caller.imageUrl,
                    ),
                  );
                  context.pushNamed(VideoCallScreen.name);
                },
                child: SvgPicture.asset('assets/svgs/video.svg'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
