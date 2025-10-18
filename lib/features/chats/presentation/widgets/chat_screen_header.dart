import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/calls/bloc/call_bloc.dart';
import 'package:muta_app/features/calls/domain/entity/call_user_entity.dart';
import 'package:muta_app/features/calls/presentation/screens/video_call_answered_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/voice_call_screen.dart';
import 'package:muta_app/features/coach/presentation/screens/coach_profile_screen.dart';

class ChatScreenHeader extends StatelessWidget {
  final String name;
  final String? image;
  final bool isVerified;
  final String receiverId;

  const ChatScreenHeader({
    super.key,
    this.name = 'Chinedu Jeremiah',
    this.image,
    this.isVerified = true,
    required this.receiverId,
  });

  @override
  Widget build(BuildContext context) {
    final callBloc = context.read<CallBloc>();
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 17),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .16),
            offset: Offset(0, 0.5),
            blurRadius: 0,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Row(
        children: [
          InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back),
          ),
          Gap(16),
          InkWell(
            onTap: () => context.pushNamed(CoachProfileScreen.name),
            child: SizedBox(
              width: MediaQuery.sizeOf(context).width * (156 / 390),
              child: Row(
                spacing: 14,
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundImage:
                        image != null
                            ? Image(
                              image: CachedNetworkImageProvider(image!),
                              errorBuilder:
                                  (context, error, stackTrace) =>
                                      Image.asset('assets/images/avatar.png'),
                            ).image
                            : AssetImage('assets/images/avatar.png'),
                  ),
                  Expanded(
                    child: Row(
                      spacing: 4,
                      children: [
                        Flexible(
                          child: Text(
                            name,
                            maxLines: 1,
                            overflow: TextOverflow.clip,
                            style: AppText.bodyLarge,
                          ),
                        ),
                        if (isVerified)
                          Icon(
                            Icons.verified,
                            color: AppColors.secondaryColor,
                            size: 16,
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ), // Placeholder for the right side
          Spacer(),
          Row(
            children: [
              InkWell(
                onTap: () {
                  callBloc.makeVoiceCall(
                    callRecipient: CallUserEntity(
                      userId: receiverId,
                      userName: name,
                      imageUrl: image,
                    ),
                  );
                  context.pushNamed(VoiceCallScreen.name);
                },
                child: SvgPicture.asset('assets/svgs/call.svg'),
              ),
              Gap(20),
              InkWell(
                onTap: () {
                  callBloc.makeVideoCall(
                    callRecipient: CallUserEntity(
                      userId: receiverId,
                      userName: name,
                      imageUrl: image,
                    ),
                  );
                  context.pushNamed(VideoCallAnsweredScreen.name);
                },
                child: SvgPicture.asset('assets/svgs/video.svg'),
              ),
              Gap(20),
              InkWell(
                onTap: () {
                  context.pushNamed(CoachProfileScreen.name);
                },
                child: Icon(Icons.more_horiz, color: AppColors.brandBlack),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
