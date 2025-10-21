import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/calls/bloc/call_bloc.dart';
import 'package:muta_app/features/calls/bloc/call_bloc_state.dart';

class VideoCallAnsweredScreen extends StatefulWidget {
  final CallBlocState callBlocState;
  const VideoCallAnsweredScreen({super.key, required this.callBlocState});

  @override
  State<VideoCallAnsweredScreen> createState() =>
      _VideoCallAnsweredScreenState();
}

class _VideoCallAnsweredScreenState extends State<VideoCallAnsweredScreen> {
  late final Timer _timer;
  ValueNotifier<int> tickNotifier = ValueNotifier<int>(0);

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      tickNotifier.value += 1;
    });
  }

  String convertTimerToTime(int tick) {
    final minutes = (tick ~/ 60).toString().padLeft(2, '0');
    final seconds = (tick % 60).toString().padLeft(2, '0');
    final hour = (tick ~/ 3600).toString().padLeft(2, '0');

    if (hour != '00') {
      return '$hour:$minutes:$seconds';
    }
    return '$minutes:$seconds';
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child:
              widget.callBlocState.remoteVideoWidget ??
              Image.asset(
                'assets/images/coach.png',
                height: MediaQuery.sizeOf(context).height,
                width: MediaQuery.sizeOf(context).width,
                fit: BoxFit.cover,
              ),
        ),

        Positioned(
          top: 21,
          left: 0,
          right: 0,
          child: SafeArea(
            child: Column(
              children: [
                Text(
                  widget.callBlocState.callRecipient?.userName ?? "Unknown",
                  style: AppText.smallText.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                ValueListenableBuilder(
                  valueListenable: tickNotifier,
                  builder: (context, value, child) {
                    return Text(
                      convertTimerToTime(value),
                      style: AppText.tinyText.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),

        Positioned(
          top: 21,
          right: 20,
          child: SafeArea(
            child: CircleAvatar(
              radius: 59 / 2,
              backgroundImage: AssetImage('assets/images/coach.png'),
            ),
          ),
        ),

        Positioned(
          left: 24,
          top: 148,
          height: 170,
          width: 120,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child:
                widget.callBlocState.localVideoWidget ??
                Image.asset('assets/images/yoga-woman.jpg', fit: BoxFit.cover),
          ),
        ),

        Positioned(
          bottom: 4,
          left: 24,
          right: 24,
          child: SafeArea(
            child: Row(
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
                        opacity: widget.callBlocState.isSpeakerOn ? 1.0 : 0.5,
                        child: Container(
                          height: 52,
                          width: 52,
                          decoration: BoxDecoration(
                            color: Color(0xffEEEFF2),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: SvgPicture.asset('assets/svgs/speaker.svg'),
                          ),
                        ),
                      ),
                    ),
                    Text(
                      'Speaker',
                      style: AppText.tinyText.copyWith(color: Colors.white),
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
                      decoration: BoxDecoration(color: Color(0xffFF3236)),
                      child: Center(
                        child: SvgPicture.asset('assets/svgs/end-call.svg'),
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
                        opacity: widget.callBlocState.isMuted ? 0.5 : 1.0,
                        child: Container(
                          height: 52,
                          width: 52,
                          decoration: BoxDecoration(
                            color: Color(0xffEEEFF2),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: SvgPicture.asset('assets/svgs/mute.svg'),
                          ),
                        ),
                      ),
                    ),
                    Text(
                      'Mute',
                      style: AppText.tinyText.copyWith(color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
