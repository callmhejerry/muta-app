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

class VoiceCallScreen extends StatelessWidget {
  static const name = 'voice-call';
  static const path = '/voice-call';
  const VoiceCallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CallBloc, CallBlocState>(
      listener: (context, state) {
        if (state.callState == CallState.callFailed ||
            state.callState == CallState.callEnded ||
            state.callState == CallState.declined ||
            state.callState == CallState.missed ||
            state.callState == CallState.unknown) {
          Future.delayed(Duration(milliseconds: 2000), () {
            if (!context.mounted) return;
            context.read<CallBloc>().resetState();
            context.pop();
          });
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: Stack(
            children: [
              if (state.callRecipient != null)
                Positioned.fill(
                  child:
                      state.callRecipient!.imageUrl != null
                          ? Image.network(
                            state.callRecipient!.imageUrl!,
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
                      SvgPicture.asset('assets/svgs/call-filled.svg'),
                      Gap(69),
                      if (state.callRecipient != null)
                        CircleAvatar(
                          radius: 150 / 2,
                          backgroundImage:
                              state.callRecipient!.imageUrl != null
                                  ? Image(
                                    image: CachedNetworkImageProvider(
                                      state.callRecipient!.imageUrl!,
                                    ),
                                    errorBuilder: (context, error, stackTrace) {
                                      return Image.asset(
                                        'assets/images/avatar.png',
                                      );
                                    },
                                  ).image
                                  : AssetImage('assets/images/avatar.png'),
                        ),
                      Gap(30),
                      Text(switch (state.callState) {
                        CallState.calling => 'Calling...',
                        CallState.joining => "Connecting...",
                        CallState.callEnded => "Call Ended",
                        CallState.callFailed => "Call Failed",
                        CallState.reconnecting => "Reconnecting...",
                        CallState.ringing => "Ringing",
                        CallState.declined => "Declined",
                        CallState.connected => "Connected",
                        CallState.missed => "Unavailable",
                        CallState.unknown => 'No Response',
                      }, style: AppText.bodyBase.copyWith(color: Colors.white)),
                      Gap(8),
                      Text(
                        state.callRecipient?.userName ?? 'unknown',
                        style: AppText.h4.copyWith(
                          fontSize: 20,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Gap(95),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            spacing: 4,
                            children: [
                              InkWell(
                                onTap: () {
                                  context.read<CallBloc>().toggleSpeaker();
                                },
                                child: Opacity(
                                  opacity: state.isSpeakerOn ? 1.0 : 0.5,
                                  child: Container(
                                    height: 52,
                                    width: 52,
                                    decoration: BoxDecoration(
                                      color: Color(0xffEEEFF2),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Center(
                                      child: SvgPicture.asset(
                                        'assets/svgs/speaker.svg',
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Text(
                                'Speaker',
                                style: AppText.tinyText.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          ClipOval(
                            child: InkWell(
                              onTap: () {
                                context.read<CallBloc>().endCall();
                              },
                              child: Container(
                                height: 80,
                                width: 80,
                                decoration: BoxDecoration(
                                  color: Color(0xffFF3236),
                                ),
                                child: Center(
                                  child: SvgPicture.asset(
                                    'assets/svgs/end-call.svg',
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Column(
                            spacing: 4,
                            children: [
                              InkWell(
                                onTap: () {
                                  context.read<CallBloc>().toggleMute();
                                },
                                child: Opacity(
                                  opacity: state.isMuted ? 0.5 : 1.0,
                                  child: Container(
                                    height: 52,
                                    width: 52,
                                    decoration: BoxDecoration(
                                      color: Color(0xffEEEFF2),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Center(
                                      child: SvgPicture.asset(
                                        'assets/svgs/mute.svg',
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Text(
                                'Mute',
                                style: AppText.tinyText.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
