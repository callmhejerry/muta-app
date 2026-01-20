import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:marquee/marquee.dart';
import 'package:muta_app/locator.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/utils/greeting.dart';
import '../../../muta_store/presentation/screen/muta_store_screen.dart';
import '../../../notification/presentation/screen/notification_screen.dart';
import '../../../user_profile/model/repository/user_repository.dart';

class CoachOverviewHeader extends StatelessWidget {
  const CoachOverviewHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 15.63, bottom: 15.63, left: 20, right: 20),
      child: StreamBuilder(
        initialData: sl<UserRepository>().user,
        stream: sl<UserRepository>().userStream,
        builder: (context, asyncSnapshot) {
          final user = asyncSnapshot.data;

          return Row(
            children: [
              ClipOval(
                child: Container(
                  height: 36,
                  width: 36,
                  color: AppColors.primaryColor,
                  child: user?.image?.imageUrl != null
                      ? CachedNetworkImage(imageUrl: user!.image!.imageUrl!)
                      : null,
                ),
              ),
              Gap(10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${getGreeting()}, ${user?.firstName ?? ''}",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        height: 1.6,
                      ),
                    ),
                    SizedBox(
                      height: 19,
                      child: Marquee(
                        text: 'Remember to drink water this morning',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                        scrollAxis: Axis.horizontal,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        blankSpace: 10.0,
                        velocity: 100.0,
                        pauseAfterRound: Duration(seconds: 1),
                        startPadding: 0.0,
                        accelerationDuration: Duration(seconds: 3),
                        accelerationCurve: Curves.linear,
                        decelerationDuration: Duration(milliseconds: 500),
                        decelerationCurve: Curves.easeOut,
                      ),
                    ),
                  ],
                ),
              ),
              Gap(20),
              InkWell(
                onTap: () {
                  context.pushNamed(MutaStoreScreen.name);
                },
                child: Column(
                  children: [
                    SvgPicture.asset('assets/svgs/store.svg'),
                    Text(
                      "Store",
                      style: AppText.tinyText.copyWith(
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
              Gap(20),
              InkWell(
                onTap: () {
                  context.pushNamed(NotificationScreen.name);
                },
                child: Badge.count(
                  count: 10,
                  isLabelVisible: false,
                  child: Icon(
                    Icons.notifications_outlined,
                    color: Color(0xff777777),
                    size: 24,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
