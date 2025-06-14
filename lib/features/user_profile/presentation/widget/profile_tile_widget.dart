import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_text.dart';

class ProfileTile extends StatelessWidget {
  final Widget icon;
  final String title;
  final VoidCallback onTap;

  const ProfileTile({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 93,
        padding: EdgeInsets.symmetric(horizontal: 25),
        child: Row(
          children: [
            icon,
            Gap(12),
            Text(title, style: AppText.bodyBase.copyWith(fontSize: 15)),
            Spacer(),
            Icon(Icons.arrow_forward_ios_rounded, color: Color(0xff737373)),
          ],
        ),
      ),
    );
  }
}
