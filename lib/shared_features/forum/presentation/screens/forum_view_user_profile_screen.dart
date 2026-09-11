import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/utils/convert_feet_inches_to_feet.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/user_app/features/subscription/presentation/routes/subscription_route.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_entity.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_profile_entity.dart';

class ForumViewUserProfileScreen extends StatelessWidget {
  final UserEntity user;
  final bool isCoach;
  const ForumViewUserProfileScreen({
    super.key,
    required this.user,
    required this.isCoach,
  });

  @override
  Widget build(BuildContext context) {
    final userProfile = (user.profileEntity as UserProfileEntity);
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
                        'Body Mass Index: *****',
                        style: AppText.smallText.copyWith(
                          color: Color(0xff737373),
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
                  Text("***", style: AppText.bodyBase),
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
              Gap(20),
              if (!isCoach)
                AppPrimaryButton(
                  onTap: () {
                    GiftSubscriptionRoute(
                      email: user.email,
                      firstName: user.firstName,
                      phoneNumber: user.phoneNumber,
                    ).push(context);
                  },
                  child: Text(
                    "Gift subscription",
                    style: AppText.buttonText.copyWith(color: Colors.white),
                  ),
                ),
              Gap(20),
            ],
          ),
        ),
      ),
    );
  }
}
