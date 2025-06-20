import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:muta_app/core/theme/app_text.dart';

class VideoCallAnsweredScreen extends StatelessWidget {
  static const name = 'video-call-answered';
  static const path = '/video-call-answered';
  const VideoCallAnsweredScreen({super.key});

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

          Positioned(
            top: 21,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Column(
                children: [
                  Text(
                    'Jimmy Doe',
                    style: AppText.smallText.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '0:01',
                    style: AppText.tinyText.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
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
              child: Image.asset(
                'assets/images/yoga-woman.jpg',
                fit: BoxFit.cover,
              ),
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
                      Container(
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
                      Text(
                        'Speaker',
                        style: AppText.tinyText.copyWith(color: Colors.white),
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
                        style: AppText.tinyText.copyWith(color: Colors.white),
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
