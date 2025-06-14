import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/user_profile/entites/user_entity.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/locator.dart';

class PersonalOverviewScreen extends StatelessWidget {
  static const name = 'personal-overview';
  static const path = 'personal-overview';
  const PersonalOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Personal Overview')),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: StreamBuilder(
          initialData: sl<UserRepository>().user,
          stream: sl<UserRepository>().userStream,
          builder: (context, asyncSnapshot) {
            final user = asyncSnapshot.data;
            if (user == null) return SizedBox();
            return Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 25, vertical: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Color(0xffEDEDED)),
              ),
              child: Column(
                children: [
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'Update photo',
                      style: AppText.bodyBase.copyWith(
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                  CircleAvatar(
                    radius: 100 / 2,
                    backgroundImage:
                        user.image != null
                            ? CachedNetworkImageProvider(user.image!)
                            : AssetImage('assets/images/avatar.png'),
                  ),
                  Gap(12),
                  Text(
                    '${user.firstName} ${user.lastName}',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  Gap(8),
                  Text(
                    'Body Mass Index: 22.8 (Normal)',
                    style: AppText.smallText.copyWith(color: Color(0xff737373)),
                  ),
                  Gap(24),
                  PersonalTile(
                    title: 'Name',
                    isInEditMode: false,
                    value: '${user.firstName} ${user.lastName}',
                  ),
                  Gap(24),
                  PersonalTile(
                    title: 'Gender',
                    isInEditMode: false,
                    value: 'male',
                  ),
                  Gap(24),
                  PersonalTile(title: 'Age', isInEditMode: false, value: '23'),
                  Gap(24),
                  PersonalTile(
                    title: 'Weight(kg)',
                    isInEditMode: false,
                    value: '63',
                  ),
                  Gap(24),
                  PersonalTile(
                    title: 'Height(ft • in)',
                    isInEditMode: false,
                    value: "6'1",
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class PersonalTile extends StatelessWidget {
  final String title;
  final bool isInEditMode;
  final String value;
  const PersonalTile({
    super.key,
    required this.isInEditMode,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppText.smallText.copyWith(color: Color(0xff737373)),
        ),
        Row(
          children: [
            Expanded(
              child: Text(
                value,
                style: AppText.bodyBase.copyWith(color: Color(0xff262626)),
              ),
            ),
            Gap(10),
            SvgPicture.asset('assets/svgs/pencil.svg'),
          ],
        ),
      ],
    );
  }
}
