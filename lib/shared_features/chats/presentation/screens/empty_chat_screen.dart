import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_text.dart';

class EmptyChatScreen extends StatelessWidget {
  const EmptyChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width * (310 / 390),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset('assets/svgs/empty-chat.svg'),
            Gap(37),
            Text(
              'Send a message to begin chat.\nPlease keep conversations respectful and professional.',
              textAlign: TextAlign.center,
              style: AppText.smallText.copyWith(color: Color(0xff9D9D9D)),
            ),
          ],
        ),
      ),
    );
  }
}
