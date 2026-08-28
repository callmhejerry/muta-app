import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/shared_features/calls/bloc/call_bloc/call_bloc.dart';

class CallControlsWidget extends StatelessWidget {
  final VoidCallback onTapEndCall;
  final bool isSpeakerOn;
  final bool isMuted;
  final VoidCallback onTapMicAction;
  final VoidCallback onTapSpeakerAction;
  const CallControlsWidget({
    super.key,
    required this.onTapEndCall,
    required this.isMuted,
    required this.isSpeakerOn,
    required this.onTapMicAction,
    required this.onTapSpeakerAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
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
                opacity: isSpeakerOn ? 1.0 : 0.5,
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
            onTap: onTapEndCall,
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
              onTap: onTapMicAction,
              child: Opacity(
                opacity: isMuted ? 0.5 : 1.0,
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
            Text('Mute', style: AppText.tinyText.copyWith(color: Colors.white)),
          ],
        ),
      ],
    );
  }
}
