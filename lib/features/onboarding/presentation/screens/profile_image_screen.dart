import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/home/presentation/screens/coach_overview_screen.dart';
import 'package:muta_app/features/shared/service/image_service.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/locator.dart';

import 'package:muta_app/router/user_shell_route.dart';
import 'package:muta_app/router/coach_shell_route.dart';

class ProfileImageScreen extends StatefulWidget {
  static const name = 'profile-image';
  static const path = '/profile-image';

  final String firstName;
  const ProfileImageScreen({super.key, required this.firstName});

  @override
  State<ProfileImageScreen> createState() => _ProfileImageScreenState();
}

class _ProfileImageScreenState extends State<ProfileImageScreen>
    with TickerProviderStateMixin {
  late final AnimationController _heartAnimationController;
  late final AnimationController _handsAnimationController;
  late final AnimationController _opacityAnimationController;

  late final Animation<Offset> _heartsAnimation;
  late final Animation<Offset> _handsAnimation;
  late final Animation<double> _opacityAnimation;

  ValueNotifier<File?> imageNotifier = ValueNotifier(null);

  Future<void> uploadImage() async {
    try {
      if (imageNotifier.value == null) return;
      final fileuploadService = sl.get<UserRepository>();
      await fileuploadService.updateProfileImage(
        imageUrl: imageNotifier.value!.path,
      );
    } catch (e, stackTrace) {
      showErrorMessage(
        e.toString(),
        title: "Failed to upload image",
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  void setImage(File? image) {
    imageNotifier.value = image;
  }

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
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  children: [
                    Gap(54),
                    SvgPicture.asset('assets/logo/app_logo.svg'),
                    Spacer(),
                    Column(
                      children: [
                        Text(
                          'You are all set, ${widget.firstName}!',
                          style: AppText.h4,
                        ),
                        Gap(22),
                        Text(
                          'We’ve finished setting up things for you. It’s time to get in shape!',
                          style: AppText.bodyBase,
                          textAlign: TextAlign.center,
                        ),
                        Gap(40),
                        ProfileImageAvatar(onImageSelected: setImage),
                      ],
                    ),
                    Spacer(flex: 2),
                    AnimatedBuilder(
                      animation: _opacityAnimationController,
                      builder: (context, _) {
                        return Opacity(
                          opacity: _opacityAnimation.value,
                          child: Column(
                            children: [
                              ValueListenableBuilder(
                                valueListenable: imageNotifier,
                                builder: (context, value, child) {
                                  if (value != null) {
                                    return AppPrimaryButton(
                                      onTap: () {
                                        uploadImage();
                                        if (AppConfig.userType ==
                                            UserType.user) {
                                          const HomeRoute().go(context);
                                        } else {
                                          context.goNamed(
                                            CoachOverviewScreen.name,
                                          );
                                        }
                                      },
                                      child: Text(
                                        'Upload and continue',
                                        style: AppText.buttonText,
                                      ),
                                    );
                                  }
                                  return SizedBox();
                                },
                              ),
                              Gap(25),
                              InkWell(
                                onTap: () {
                                  if (AppConfig.userType == UserType.user) {
                                    const HomeRoute().go(context);
                                  } else {
                                    const CoachOverviewRoute().go(context);
                                  }
                                },
                                child: Text(
                                  'Add later',
                                  style: AppText.bodyBase.copyWith(
                                    color: AppColors.primaryColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    Gap(30),
                  ],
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

class ProfileImageAvatar extends StatefulWidget {
  final void Function(File? image) onImageSelected;
  const ProfileImageAvatar({super.key, required this.onImageSelected});

  @override
  State<ProfileImageAvatar> createState() => _ProfileImageAvatarState();
}

class _ProfileImageAvatarState extends State<ProfileImageAvatar> {
  File? image;

  Future<void> getImage() async {
    try {
      final imageService = sl.get<ImageService>();
      final image = await imageService.pickAndProcessImage();
      setState(() {
        this.image = image;
        widget.onImageSelected(image);
      });
    } catch (e, stackTrace) {
      showErrorMessage(
        e.toString(),
        title: "Failed to add image",
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: InkWell(
        onTap: () {
          getImage();
        },
        child: SizedBox(
          height: 175,
          width: 175,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned.fill(
                child: ClipOval(child: ColoredBox(color: Color(0xffE9E9E9))),
              ),
              if (image == null)
                Positioned(
                  bottom: -41,
                  left: 0,
                  right: 0,
                  child: Column(
                    spacing: 9,
                    children: [
                      Container(
                        height: 54,
                        width: 54,
                        decoration: BoxDecoration(
                          color: Color(0xffD6D6D6),
                          shape: BoxShape.circle,
                        ),
                      ),
                      Container(
                        height: 99,
                        width: 99,
                        decoration: BoxDecoration(
                          color: Color(0xffD6D6D6),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                )
              else
                Image.file(image!),
              if (image == null)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0),
                  child: Text(
                    'Click to add a profile picture',
                    textAlign: .center,
                    style: AppText.smallText.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              Container(
                height: 175,
                width: 175,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.transparent,
                  border: Border.all(color: AppColors.primaryColor, width: 5),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
