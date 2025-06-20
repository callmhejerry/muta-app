import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_text.dart';

class VideoCallScreen extends StatelessWidget {
  static const name = 'video-call';
  static const path = '/video-call';
  const VideoCallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/coach.png',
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
                  CircleAvatar(
                    radius: 150 / 2,
                    backgroundImage: AssetImage('assets/images/coach.png'),
                  ),
                  Gap(30),
                  Text(
                    'Calling...',
                    style: AppText.bodyBase.copyWith(color: Colors.white),
                  ),
                  Gap(8),
                  Text(
                    'Chinedu Jeremiah',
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
                          Container(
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
                          Text(
                            'Speaker',
                            style: AppText.tinyText.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        height: 80,
                        width: 80,
                        decoration: BoxDecoration(
                          color: Color(0xffFF3236),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: SvgPicture.asset('assets/svgs/end-call.svg'),
                        ),
                      ),
                      Column(
                        spacing: 4,
                        children: [
                          Container(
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
  }
}
