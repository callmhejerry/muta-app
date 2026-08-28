import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/utils/convert_feet_inches_to_feet.dart';
import 'package:muta_app/core/utils/get_bmi_pointer_position.dart';
import 'package:muta_app/shared_features/coach/bloc/coach_guidance_bloc/coach_guidance_bloc.dart';
import 'package:muta_app/shared_features/coach/presentation/screens/personalized_guide_screen.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_entity.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_profile_entity.dart';

import '../../../../../locator.dart';

class ViewUserProfileScreen extends StatelessWidget {
  final UserEntity user;
  const ViewUserProfileScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final userProfile = (user.profileEntity as UserProfileEntity);
    final bmi = userProfile.bmi();
    return Scaffold(
      appBar: AppBar(
        title: Text('User Profile'),
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(16),
              Align(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 150,
                      height: 150,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: user.image?.imageUrl != null
                              ? CachedNetworkImageProvider(
                                  user.image!.imageUrl!,
                                )
                              : AssetImage('assets/images/coach.png'),
                          fit: BoxFit.cover,
                        ),
                        border: Border.all(color: AppColors.neutrals),
                      ),
                    ),
                    Gap(16),
                    Text(
                      "${user.firstName} ${user.lastName}",
                      style: AppText.smallText.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Gap(8),
                    if (user.userType == UserType.user)
                      Text(
                        'Body Mass Index: ${bmi ?? 'nill'} (${bmi == null ? 'nill' : getBMIPointerPosition(double.parse(bmi)).status})',
                        style: AppText.smallText.copyWith(
                          color: Color(0xff737373),
                        ),
                      ),
                    Gap(16),
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 6,
                        horizontal: 16,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xffD0E5FD),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Text(
                        "View progress data",
                        style: AppText.smallText.copyWith(
                          color: Color(0xff062549),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Gap(10),
                    InkWell(
                      borderRadius: BorderRadius.circular(50),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return BlocProvider(
                                create: (context) => CoachGuidanceBloc(
                                  coachGuidanceRepository: sl(),
                                ),
                                child: PersonalizedGuideScreen(user: user),
                              );
                            },
                          ),
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 6,
                          horizontal: 16,
                        ),
                        decoration: BoxDecoration(
                          color: Color(0xffD0E5FD),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Text(
                          "Create a personalized guide",
                          style: AppText.smallText.copyWith(
                            color: Color(0xff062549),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Divider(color: Color(0xffD1D5DB), height: 40),

              Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Name',
                    style: AppText.smallText.copyWith(color: Color(0xff737373)),
                  ),
                  Text(
                    "${user.firstName} ${user.lastName}",
                    style: AppText.bodyBase,
                  ),
                ],
              ),
              Gap(24),
              Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Gender',
                    style: AppText.smallText.copyWith(color: Color(0xff737373)),
                  ),
                  Text(user.profileEntity.gender, style: AppText.bodyBase),
                ],
              ),
              Gap(24),
              Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Age',
                    style: AppText.smallText.copyWith(color: Color(0xff737373)),
                  ),
                  Text(userProfile.age ?? 'nil', style: AppText.bodyBase),
                ],
              ),
              Gap(24),
              Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Weight(kg)',
                    style: AppText.smallText.copyWith(color: Color(0xff737373)),
                  ),
                  Text(
                    userProfile.weight?['value'].toString() ?? "nil",
                    style: AppText.bodyBase,
                  ),
                ],
              ),
              Gap(24),
              Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Height(ft·in)',
                    style: AppText.smallText.copyWith(color: Color(0xff737373)),
                  ),
                  Text(
                    feetToFeetInches(userProfile.height?['value']) ?? "nil",
                    style: AppText.bodyBase,
                  ),
                ],
              ),
              Gap(24),
              Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Main goal(s)',
                    style: AppText.smallText.copyWith(color: Color(0xff737373)),
                  ),

                  Wrap(
                    spacing: 21,
                    runSpacing: 16,
                    children: userProfile.fitnessGoal.map((fitnessGoal) {
                      return Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Color(0xffEBEDF0),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          fitnessGoal,
                          style: AppText.tinyText.copyWith(
                            color: AppColors.neutrals,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
