import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:muta_app/core/theme/app_colors.dart';

class AppPrimaryButton extends StatelessWidget {
  final bool isDisabled;
  final Widget child;
  final VoidCallback onTap;
  final bool showLoading;
  const AppPrimaryButton({
    super.key,
    this.isDisabled = false,
    required this.child,
    required this.onTap,
    this.showLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: isDisabled ? .5 : 1,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(63),
        child: Container(
          height: 46,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xff147DF5), Color(0xff0968D4)],
            ),
            boxShadow: [
              BoxShadow(
                blurStyle: BlurStyle.inner,
                blurRadius: 1,
                spreadRadius: 0,
                offset: Offset(0, -1),
                color: Color(0xff89BEFA).withValues(alpha: .4),
              ),
              BoxShadow(
                blurStyle: BlurStyle.inner,
                blurRadius: 4,
                spreadRadius: 0,
                offset: Offset(0, 2),
                color: Color(0xff5FAAFF),
              ),
            ],
            borderRadius: BorderRadius.circular(63),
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

class AppSecondaryButton extends StatelessWidget {
  final bool isDisabled;
  final Widget child;
  final VoidCallback onTap;
  const AppSecondaryButton({
    super.key,
    this.isDisabled = false,
    required this.child,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      splashColor: AppColors.primaryColor.withValues(alpha: .05),
      borderRadius: BorderRadius.circular(50),
      child: Container(
        height: 46,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          border: Border.all(color: AppColors.primaryColor, width: 2),
        ),
        alignment: Alignment.center,
        child: child,
      ),
    );
  }
}
