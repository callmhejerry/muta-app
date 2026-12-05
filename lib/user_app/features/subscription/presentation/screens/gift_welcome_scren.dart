import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/responsive_app_frame.dart';

class GiftWelcomeScreen extends StatelessWidget {
  const GiftWelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/gift_welcome_image.jpg',
              fit: BoxFit.cover,
              color: Colors.black.withValues(alpha: 0.6),
              colorBlendMode: BlendMode.darken,
            ),
          ),
          Positioned.fill(
            child: SafeArea(
              child: /* #33 */ ScrollableFill(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    children: [
                      Gap(89),
                      Column(
                        children: [
                          SvgPicture.asset('assets/logo/app_logo.svg'),
                          SvgPicture.asset('assets/logo/app_logo_white.svg'),
                        ],
                      ),
                      Spacer(),
                      Padding(
                        padding: .symmetric(horizontal: 5),
                        child: Column(
                          spacing: 19,
                          children: [
                            Text(
                              "Care for the ones you love",
                              style: TextStyle(
                                color: Color(0xffF9FFFC),
                                fontSize: 19,
                                height: 1.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              "MutaFit lets you surprise your friends and family with thoughtful fitness and wellness gifts—helping them stay active, healthy, and motivated together.",
                              textAlign: .center,
                              style: TextStyle(
                                height: 1.5,
                                color: Color(0xffF9FFFC),
                                fontSize: 16,
                                fontWeight: .w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Gap(70),
                      AppPrimaryButton(
                        onTap: () {
                          context.pop();
                        },
                        child: Text("Continue", style: AppText.buttonText),
                      ),
                      Gap(19),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
