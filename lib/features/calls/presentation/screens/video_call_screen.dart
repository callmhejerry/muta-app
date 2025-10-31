import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/calls/bloc/call_bloc/call_bloc.dart';
import 'package:muta_app/features/calls/bloc/call_bloc/call_bloc_state.dart';
import 'package:muta_app/features/calls/presentation/screens/video_call_answered_screen.dart';
import 'package:muta_app/features/calls/presentation/widgets/calls_control_widget.dart';

class VideoCallScreen extends StatelessWidget {
  static const name = 'video-call';
  static const path = '/video-call';
  const VideoCallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<CallBloc, CallBlocState>(
        listener: (context, state) {
          if (state.callState == CallState.callFailed ||
              state.callState == CallState.callEnded ||
              state.callState == CallState.unknown ||
              state.callState == CallState.declined ||
              state.callState == CallState.missed) {
            Future.delayed(Duration(milliseconds: 2000), () {
              if (!context.mounted) return;
              context.read<CallBloc>().resetState();
              context.pop();
            });
          }
        },
        builder: (context, state) {
          if (state.callState == CallState.connected) {
            return VideoCallAnsweredScreen(callBlocState: state);
          }

          return VideoCallRingingScreen(callState: state);
        },
      ),
    );
  }
}

class VideoCallRingingScreen extends StatelessWidget {
  final CallBlocState callState;
  const VideoCallRingingScreen({super.key, required this.callState});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (callState.callRecipient != null)
          Positioned.fill(
            child:
                callState.callRecipient!.imageUrl != null
                    ? Image.network(
                      callState.callRecipient!.imageUrl!,
                      height: MediaQuery.sizeOf(context).height,
                      width: MediaQuery.sizeOf(context).width,
                      fit: BoxFit.cover,
                    )
                    : Image.asset(
                      'assets/images/avatar.png',
                      height: MediaQuery.sizeOf(context).height,
                      width: MediaQuery.sizeOf(context).width,
                      fit: BoxFit.cover,
                    ),
          ),
        Positioned.fill(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 9, sigmaY: 9),
            child: Container(color: Colors.black.withValues(alpha: 0.7)),
          ),
        ),
        Positioned.fill(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset('assets/svgs/video-filled.svg'),
                Gap(69),
                if (callState.callRecipient != null)
                  CircleAvatar(
                    radius: 150 / 2,
                    backgroundImage:
                        callState.callRecipient!.imageUrl != null
                            ? Image(
                              image: CachedNetworkImageProvider(
                                callState.callRecipient!.imageUrl!,
                              ),
                              errorBuilder: (context, error, stackTrace) {
                                return Image.asset('assets/images/avatar.png');
                              },
                            ).image
                            : AssetImage('assets/images/avatar.png'),
                  ),

                Gap(30),
                Text(switch (callState.callState) {
                  CallState.calling => 'Calling...',
                  CallState.joining => "Connecting...",
                  CallState.reconnecting => "Reconnecting...",
                  CallState.callEnded => "Call Ended",
                  CallState.callFailed => "Call Failed",
                  CallState.ringing => "Ringing",
                  CallState.connected => "Connected",
                  CallState.declined => "Declined",
                  CallState.missed => "Unavailable",
                  CallState.unknown => "No Response",
                }, style: AppText.bodyBase.copyWith(color: Colors.white)),
                Gap(8),
                Text(
                  callState.callRecipient?.userName ?? 'unknown',
                  style: AppText.h4.copyWith(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Gap(95),
                CallControlsWidget(
                  onTapEndCall: () {
                    context.read<CallBloc>().endCall();
                  },
                  isSpeakerOn: callState.isSpeakerOn,
                  isMuted: callState.isMuted,
                  onTapMicAction: () {
                    context.read<CallBloc>().toggleMute();
                  },
                  onTapSpeakerAction: () {
                    context.read<CallBloc>().toggleSpeaker();
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
