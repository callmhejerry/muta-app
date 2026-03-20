import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/widgets/custom_popup_menu.dart';
import 'package:muta_app/features/calls/bloc/call_bloc/call_bloc.dart';
import 'package:muta_app/features/calls/bloc/schedule_call_bloc/schedule_call_bloc.dart';
import 'package:muta_app/features/calls/domain/entity/call_user_entity.dart';
import 'package:muta_app/features/calls/presentation/screens/schedule_call_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/video_call_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/voice_call_screen.dart';
import 'package:muta_app/features/coach/presentation/screens/coach_profile_screen.dart';
import 'package:muta_app/features/coach/presentation/screens/personalized_guide_screen.dart';
import 'package:muta_app/features/user_profile/entites/user_entity.dart';
import 'package:muta_app/features/user_profile/entites/user_profile_entity.dart';
import 'package:muta_app/features/user_profile/presentation/screens/view_user_profile_screen.dart';

import '../../../../client/web_socket_client.dart';
import '../../../../locator.dart';
import '../../../coach/bloc/coach_guidance_bloc/coach_guidance_bloc.dart';

class ChatScreenHeader extends StatefulWidget {
  final UserEntity user;

  const ChatScreenHeader({super.key, required this.user});

  @override
  State<ChatScreenHeader> createState() => _ChatScreenHeaderState();
}

class _ChatScreenHeaderState extends State<ChatScreenHeader> {
  final popupMenuController = CustomPopupMenuController();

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
          StreamBuilder(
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
                  return InkWell(
                    onTap: () {
                      switch (AppConfig.userType) {
                        case UserType.coach:
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) {
                                return ViewUserProfileScreen(user: widget.user);
                              },
                            ),
                          );
                          break;
                        case UserType.user:
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return CoachProfileScreen(
                                  fullname:
                                      '${widget.user.firstName} ${widget.user.lastName}',
                                  gender: widget.user.profileEntity.gender,
                                  image: widget.user.image?.imageUrl,
                                  isVerified: widget.user.isCoachVerified,
                                  location:
                                      (widget.user.profileEntity
                                              as CoachProfileEntity)
                                          .location,
                                  specialties:
                                      (widget.user.profileEntity
                                              as CoachProfileEntity)
                                          .specialty,
                                  yearsOfExperience:
                                      (widget.user.profileEntity
                                              as CoachProfileEntity)
                                          .yearsOfExperience
                                          .toString(),
                                );
                              },
                            ),
                          );
                      }
                    },
                    child: SizedBox(
                      width: MediaQuery.sizeOf(context).width * (156 / 390),
                      child: Row(
                        spacing: 14,
                        children: [
                          CircleAvatar(
                            radius: 20,
                            backgroundImage: widget.user.image?.imageUrl != null
                                ? Image(
                                    image: CachedNetworkImageProvider(
                                      widget.user.image!.imageUrl!,
                                    ),
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            Image.asset(
                                              'assets/images/avatar.png',
                                            ),
                                  ).image
                                : AssetImage('assets/images/avatar.png'),
                          ),
                          Expanded(
                            child: Row(
                              spacing: 4,
                              children: [
                                Flexible(
                                  child: Text(
                                    "${widget.user.firstName ?? ""} ${widget.user.lastName ?? ""}",
                                    maxLines: 1,
                                    overflow: TextOverflow.clip,
                                    style: AppText.bodyLarge,
                                  ),
                                ),
                                if (widget.user.isCoachVerified)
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
                  );
              }
            },
          ), // Placeholder for the right side
          Spacer(),
          Row(
            children: [
              InkWell(
                onTap: () {
                  callBloc.makeVoiceCall(
                    callRecipient: CallUserEntity(
                      userId: widget.user.id,
                      userName:
                          "${widget.user.firstName ?? ""} ${widget.user.lastName ?? ""}",
                      imageUrl: widget.user.image?.imageUrl,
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
                      userId: widget.user.id,
                      userName:
                          "${widget.user.firstName ?? ""} ${widget.user.lastName ?? ""}",
                      imageUrl: widget.user.image?.imageUrl,
                    ),
                  );
                  context.pushNamed(VideoCallScreen.name);
                },
                child: SvgPicture.asset('assets/svgs/video.svg'),
              ),
              Gap(20),
              if (AppConfig.userType == .coach)
                CustomPopupMenu(
                  popupMenuController: popupMenuController,
                  relativePosition: Offset(-150, 35), // Fixed position
                  width: 150,
                  backgroundColor: Colors.white,
                  borderRadius: 7,
                  border: Border.all(color: Color(0xffD1D5DB)),
                  boxShadow: [
                    BoxShadow(
                      offset: Offset(0, 4),
                      color: Colors.black.withValues(alpha: .16),
                      blurRadius: 4,
                    ),
                  ],
                  content: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(7),
                      boxShadow: [
                        BoxShadow(
                          offset: Offset(0, 4),
                          color: Colors.black.withValues(alpha: .16),
                          blurRadius: 4,
                          spreadRadius: 0,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: .min,
                      crossAxisAlignment: .start,
                      children: [
                        InkWell(
                          onTap: () {
                            popupMenuController.removeOverlay();
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) {
                                  return ViewUserProfileScreen(
                                    user: widget.user,
                                  );
                                },
                              ),
                            );
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            child: Text(
                              "View User Profile",
                              style: AppText.smallText.copyWith(
                                color: AppColors.brandBlack,
                              ),
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            popupMenuController.removeOverlay();
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return BlocProvider(
                                    create: (context) =>
                                        ScheduleCallBloc(callRepository: sl()),
                                    child: ScheduleCallScreen(
                                      userId: widget.user.id,
                                      username:
                                          "${widget.user.firstName} ${widget.user.lastName}",
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            child: Text(
                              "Schedule Call",
                              style: AppText.smallText.copyWith(
                                color: AppColors.brandBlack,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  child: Icon(Icons.more_horiz, color: AppColors.brandBlack),
                )
              else
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return BlocProvider(
                            create: (context) => CoachGuidanceBloc(
                              coachGuidanceRepository: sl(),
                            ),
                            child: PersonalizedGuideScreen(user: widget.user),
                          );
                        },
                      ),
                    );
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) {
                          return ViewUserProfileScreen(user: widget.user);
                        },
                      ),
                    );
                  },
                  child: SvgPicture.asset("assets/svgs/carbon.svg"),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
