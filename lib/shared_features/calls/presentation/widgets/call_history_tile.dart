import 'package:muta_app/core/utils/app_config.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/utils/datetime_extention.dart';
import 'package:muta_app/shared_features/calls/bloc/call_bloc/call_bloc.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_entity.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_history_entity.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_user_entity.dart';

import '../routes/coach_call_route.dart';
import '../routes/user_call_route.dart';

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
            backgroundImage: caller.imageUrl != null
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
              crossAxisAlignment: CrossAxisAlignment.start,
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
                      userId: caller.userId,
                      userName: caller.userName,
                      imageUrl: caller.imageUrl,
                    ),
                  );
                  (AppConfig.userType == UserType.user
                      ? const UserVoiceCallRoute().push(context)
                      : const CoachVoiceCallRoute().push(context));
                },
                child: SvgPicture.asset('assets/svgs/call.svg'),
              ),
              InkWell(
                onTap: () {
                  final callBloc = context.read<CallBloc>();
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
