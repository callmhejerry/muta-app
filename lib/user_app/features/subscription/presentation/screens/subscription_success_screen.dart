import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

import 'package:muta_app/core/theme/app_text.dart';

import 'package:muta_app/core/widgets/app_button.dart';

import '../../../home/presentation/route/home_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../my_coaches/presentation/my_coaches_screen.dart';
import '../../bloc/manage_subcription_bloc/manage_subcription_bloc.dart';
import 'package:muta_app/core/widgets/responsive_app_frame.dart';

class SubscriptionSuccessScreen extends StatefulWidget {
  const SubscriptionSuccessScreen({super.key});

  @override
  State<SubscriptionSuccessScreen> createState() =>
      _SubscriptionSuccessScreenState();
}

class _SubscriptionSuccessScreenState extends State<SubscriptionSuccessScreen>
    with TickerProviderStateMixin {
  late final AnimationController _heartAnimationController;
  late final AnimationController _handsAnimationController;
  late final AnimationController _opacityAnimationController;

  late final Animation<Offset> _heartsAnimation;
  late final Animation<Offset> _handsAnimation;
  late final Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _heartAnimationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 2500),
    );
    _handsAnimationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 3),
    );

    _opacityAnimationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 3),
    );

    _opacityAnimation = Tween<double>(end: 1, begin: 0).animate(
      CurvedAnimation(
        parent: _opacityAnimationController,
        curve: Curves.easeOut,
      ),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _handsAnimationController.forward();
      _heartAnimationController.forward();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final screenHeight = MediaQuery.sizeOf(context).height;
    final endHeartsHeight = -206.0;

    _heartsAnimation = Tween<Offset>(
      begin: Offset(0, screenHeight),
      end: Offset(0, endHeartsHeight),
    ).animate(_heartAnimationController);

    _handsAnimation = Tween<Offset>(
      begin: Offset(0, MediaQuery.sizeOf(context).height),
      end: Offset(0, MediaQuery.sizeOf(context).height - 236),
    ).animate(_handsAnimationController);

    _handsAnimationController.addStatusListener((status) {
      if (status == AnimationStatus.reverse) {
        _opacityAnimationController.forward();
      }
      if (status == AnimationStatus.completed) {
        _handsAnimationController.reverse();
      }
    });
  }

  @override
  void dispose() {
    _heartAnimationController.dispose();
    _handsAnimationController.dispose();
    _opacityAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: SafeArea(
              child: /* #33 */ ScrollableFill(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    children: [
                      Gap(54),
                      SvgPicture.asset('assets/logo/app_logo.svg'),
                      Spacer(),
                      Column(
                        children: [
                          Text("You're all set! 🎉", style: AppText.h4),
                          Gap(22),
                          Text(
                            "Premium is now active. It's time to train smarter and achieve your goals.",
                            style: AppText.bodyBase,
                            textAlign: TextAlign.center,
                          ),
                          Gap(24),
                          Image.asset(
                            "assets/images/star.png",
                            height: 232,
                            width: 232,
                            fit: .cover,
                          ),
                        ],
                      ),
                      Spacer(flex: 2),
                      AnimatedBuilder(
                        animation: _opacityAnimationController,
                        builder: (context, _) {
                          return Opacity(
                            opacity: _opacityAnimation.value,
                            child: AppPremiumButton(
                              onTap: () {
                                const HomeRoute().go(context);
                              },
                              child: Text(
                                'Start my journey',
                                style: AppText.buttonText,
                              ),
                            ),
                          );
                        },
                      ),
                      Gap(8),
                      // #10: Premium immediately unlocks direct coach access
                      TextButton.icon(
                        onPressed: () {
                          context
                              .read<ManageSubcriptionBloc>()
                              .getSubscriptionStatus();
                          openMyCoaches(context);
                        },
                        icon: const Icon(Icons.sports_gymnastics, size: 18),
                        label: Text(
                          'Meet my coaches',
                          style: AppText.bodyBase.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Gap(22),
                    ],
                  ),
                ),
              ),
            ),
          ),

          AnimatedBuilder(
            animation: _handsAnimationController,
            builder: (context, _) {
              return Positioned(
                left: 0,
                right: 0,
                height: 246,
                child: Transform.translate(
                  offset: _handsAnimation.value,
                  child: SvgPicture.asset('assets/svgs/hands.svg'),
                ),
              );
            },
          ),
          AnimatedBuilder(
            animation: _heartAnimationController,
            builder: (context, _) {
              return Positioned(
                left: 0,
                right: 0,
                // bottom: -10,
                child: Transform.translate(
                  offset: _heartsAnimation.value,
                  child: Image.asset(
                    'assets/images/hearts.png',
                    height: 206,
                    width: 130,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
