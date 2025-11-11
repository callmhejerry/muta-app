import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'dart:math';

class AppPrimaryButton extends StatelessWidget {
  final bool isDisabled;
  final Widget child;
  final VoidCallback onTap;
  final bool showLoading;
  final double height;
  final List<Color>? gradientColors;

  const AppPrimaryButton({
    super.key,
    this.isDisabled = false,
    required this.child,
    required this.onTap,
    this.showLoading = false,
    this.height = 46,
    this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: isDisabled ? .5 : 1,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(63),
        child: Container(
          height: min(height, height / 847 * MediaQuery.sizeOf(context).height),
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.white.withValues(alpha: .2),
              width: 1,
            ),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: gradientColors ?? [Color(0xff147DF5), Color(0xff0968D4)],
            ),
            borderRadius: BorderRadius.circular(63),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: .3),
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
              BoxShadow(
                color: Colors.white.withValues(alpha: .1),
                blurRadius: 4,
                offset: Offset(0, -2),
              ),
            ],

            // boxShadow: [
            //   BoxShadow(
            //     blurStyle: BlurStyle.inner,
            //     blurRadius: 1,
            //     spreadRadius: 0,
            //     offset: Offset(0, -1),
            //     color: Color(0xff89BEFA).withValues(alpha: .4),
            //   ),
            //   BoxShadow(
            //     blurStyle: BlurStyle.inner,
            //     blurRadius: 4,
            //     spreadRadius: 0,
            //     offset: Offset(0, 2),
            //     color: Color(0xff5FAAFF),
            //   ),
            // ],
          ),
          alignment: Alignment.center,
          child:
              showLoading
                  ? SpinKitFadingCircle(color: Colors.white, size: 20)
                  : child,
        ),
      ),
    );
  }
}

class AppGrayButton extends StatelessWidget {
  final bool isDisabled;
  final Widget child;
  final VoidCallback onTap;
  final bool showLoading;
  final double height;

  const AppGrayButton({
    super.key,
    this.isDisabled = false,
    required this.child,
    required this.onTap,
    this.showLoading = false,
    this.height = 46,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(63),
      child: Opacity(
        opacity: isDisabled ? .5 : 1,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(63),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
            child: Container(
              height: min(
                height,
                height / 847 * MediaQuery.sizeOf(context).height,
              ),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Color(0xffA5A5A5).withValues(alpha: .6),
                border: Border.all(
                  color: Colors.white.withValues(alpha: .2),
                  width: 1,
                ),
                // gradient: LinearGradient(
                //   begin: Alignment.topCenter,
                //   end: Alignment.bottomCenter,
                //   colors: gradientColors ?? [Color(0xff147DF5), Color(0xff0968D4)],
                // ),
                borderRadius: BorderRadius.circular(63),
                boxShadow: [
                  BoxShadow(
                    color: Colors.white.withValues(alpha: .3),
                    blurRadius: 1.11,
                    offset: Offset(0, -1.11),
                    spreadRadius: 0,
                    blurStyle: BlurStyle.outer,
                  ),
                  BoxShadow(
                    color: Colors.white.withValues(alpha: .8),
                    blurRadius: 4.45,
                    offset: Offset(0, 2.23),
                    spreadRadius: 0,
                    blurStyle: BlurStyle.outer,
                  ),
                ],

                // boxShadow: [
                //   BoxShadow(
                //     blurStyle: BlurStyle.inner,
                //     blurRadius: 1,
                //     spreadRadius: 0,
                //     offset: Offset(0, -1),
                //     color: Color(0xff89BEFA).withValues(alpha: .4),
                //   ),
                //   BoxShadow(
                //     blurStyle: BlurStyle.inner,
                //     blurRadius: 4,
                //     spreadRadius: 0,
                //     offset: Offset(0, 2),
                //     color: Color(0xff5FAAFF),
                //   ),
                // ],
              ),
              alignment: Alignment.center,
              child:
                  showLoading
                      ? SpinKitFadingCircle(color: Colors.white, size: 20)
                      : child,
            ),
          ),
        ),
      ),
    );
  }
}

class AppSecondaryButton extends StatelessWidget {
  final bool isDisabled;
  final Widget child;
  final VoidCallback onTap;
  final double height;
  final double width;
  final bool showLoading;
  final Color color;
  const AppSecondaryButton({
    super.key,
    this.isDisabled = false,
    required this.child,
    required this.onTap,
    this.height = 46,
    this.showLoading = false,
    this.width = double.infinity,
    this.color = AppColors.primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isDisabled ? null : onTap,
      splashColor: color.withValues(alpha: .05),
      borderRadius: BorderRadius.circular(50),
      child: Opacity(
        opacity: isDisabled ? 0.5 : 1,
        child: Container(
          height: height,
          width: width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            border: Border.all(color: color, width: 2),
          ),
          alignment: Alignment.center,
          child:
              showLoading ? SpinKitFadingCircle(color: color, size: 20) : child,
        ),
      ),
    );
  }
}

class AppPrimaryErrorButton extends StatelessWidget {
  final bool isDisabled;
  final Widget child;
  final VoidCallback onTap;
  final bool showLoading;
  final double height;

  const AppPrimaryErrorButton({
    super.key,
    this.isDisabled = false,
    required this.child,
    required this.onTap,
    this.showLoading = false,
    this.height = 46,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: isDisabled ? .5 : 1,
      child: InkWell(
        onTap: onTap,

        borderRadius: BorderRadius.circular(63),
        child: Container(
          height: height,
          width: double.infinity,

          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.white.withValues(alpha: .2),
              width: 1,
            ),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xffFA1B1B), Color(0xffDB0707)],
            ),
            borderRadius: BorderRadius.circular(63),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: .3),
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
              BoxShadow(
                color: Colors.white.withValues(alpha: .1),
                blurRadius: 4,
                offset: Offset(0, -2),
              ),
            ],

            // boxShadow: [
            //   BoxShadow(
            //     blurStyle: BlurStyle.inner,
            //     blurRadius: 1,
            //     spreadRadius: 0,
            //     offset: Offset(0, -1),
            //     color: Color(0xff89BEFA).withValues(alpha: .4),
            //   ),
            //   BoxShadow(
            //     blurStyle: BlurStyle.inner,
            //     blurRadius: 4,
            //     spreadRadius: 0,
            //     offset: Offset(0, 2),
            //     color: Color(0xff5FAAFF),
            //   ),
            // ],
          ),
          alignment: Alignment.center,
          child:
              showLoading
                  ? SpinKitFadingCircle(color: Colors.white, size: 20)
                  : child,
        ),
      ),
    );
  }
}

class AppPremiumButton extends StatelessWidget {
  final bool isDisabled;
  final Widget child;
  final VoidCallback onTap;
  final bool showLoading;
  final double height;

  const AppPremiumButton({
    super.key,
    this.isDisabled = false,
    required this.child,
    required this.onTap,
    this.showLoading = false,
    this.height = 46,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: isDisabled ? .5 : 1,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(63),
        child: Container(
          height: height,
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.white.withValues(alpha: .2),
              width: 1,
            ),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xffFF6B35), Color(0xffDF3E03)],
            ),
            borderRadius: BorderRadius.circular(63),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: .3),
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
              BoxShadow(
                color: Colors.white.withValues(alpha: .1),
                blurRadius: 4,
                offset: Offset(0, -2),
              ),
            ],

            // boxShadow: [
            //   BoxShadow(
            //     blurStyle: BlurStyle.inner,
            //     blurRadius: 1,
            //     spreadRadius: 0,
            //     offset: Offset(0, -1),
            //     color: Color(0xff89BEFA).withValues(alpha: .4),
            //   ),
            //   BoxShadow(
            //     blurStyle: BlurStyle.inner,
            //     blurRadius: 4,
            //     spreadRadius: 0,
            //     offset: Offset(0, 2),
            //     color: Color(0xff5FAAFF),
            //   ),
            // ],
          ),
          alignment: Alignment.center,
          child:
              showLoading
                  ? SpinKitFadingCircle(color: Colors.white, size: 20)
                  : child,
        ),
      ),
    );
  }
}
