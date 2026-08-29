import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';

class CoachProfileScreenData {
  final bool canSelect;
  final String fullname;
  final String gender;
  final String yearsOfExperience;
  final String location;
  final List<String> specialties;
  final bool isVerified;
  final String? image;

  const CoachProfileScreenData({
    required this.canSelect,
    required this.fullname,
    required this.gender,
    required this.isVerified,
    required this.location,
    required this.specialties,
    required this.yearsOfExperience,
    required this.image,
  });
}

class CoachProfileScreen extends StatelessWidget {
  final CoachProfileScreenData coachProfileScreenData;
  const CoachProfileScreen({super.key, required this.coachProfileScreenData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Coach Profile'),
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      bottomNavigationBar: coachProfileScreenData.canSelect
          ? SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
                child: AppPrimaryButton(
                  onTap: () {
                    context.pop(true);
                  },
                  child: Text("Select Coach", style: AppText.buttonText),
                ),
              ),
            )
          : null,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: coachProfileScreenData.image != null
                            ? CachedNetworkImageProvider(
                                coachProfileScreenData.image!,
                              )
                            : AssetImage('assets/images/coach.png'),
                        fit: BoxFit.cover,
                      ),
                      border: Border.all(color: AppColors.neutrals),
                    ),
                  ),
                  Gap(16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 4,
                    children: [
                      Text(
                        coachProfileScreenData.fullname,
                        style: AppText.smallText.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (coachProfileScreenData.isVerified)
                        Icon(
                          Icons.verified,
                          color: AppColors.secondaryColor,
                          size: 16,
                        ),
                    ],
                  ),
                ],
              ),

              Gap(25),
              Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Name',
                    style: AppText.smallText.copyWith(color: Color(0xff737373)),
                  ),
                  Text(
                    coachProfileScreenData.fullname,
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
                  Text(coachProfileScreenData.gender, style: AppText.bodyBase),
                ],
              ),
              Gap(24),
              Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Experience',
                    style: AppText.smallText.copyWith(color: Color(0xff737373)),
                  ),
                  Text(
                    '${coachProfileScreenData.yearsOfExperience}+ years',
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
                    'Location',
                    style: AppText.smallText.copyWith(color: Color(0xff737373)),
                  ),
                  Text(
                    '${coachProfileScreenData.location}, NG',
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
                    'Specialties',
                    style: AppText.smallText.copyWith(color: Color(0xff737373)),
                  ),

                  Wrap(
                    spacing: 21,
                    runSpacing: 16,
                    children: coachProfileScreenData.specialties.map((
                      specialty,
                    ) {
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
                          specialty,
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
