import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';

class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    required this.hintText,
    this.focusNode,
    this.prefixIcon,
    this.suffixIcon,
    this.title,
    this.controller,
    this.validator,
    this.keyboardType,
    this.maxLength,
    this.maxlines,
    this.minlines,
    this.obsureText = false,
    this.autovalidateMode,
  });

  final String? Function(String? input)? validator;
  final String hintText;
  final FocusNode? focusNode;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Widget? title;
  final TextInputType? keyboardType;
  final int? minlines;
  final int? maxlines;
  final int? maxLength;
  final TextEditingController? controller;
  final bool obsureText;
  final AutovalidateMode? autovalidateMode;

  @override
  State<AppTextField> createState() => AppTextFieldState();
}

class AppTextFieldState extends State<AppTextField> {
  late final FocusNode focusNode;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    focusNode = widget.focusNode ?? FocusNode();
    focusNode.addListener(_validateFieldAfterUnfocus);
  }

  @override
  void dispose() {
    focusNode.removeListener(_validateFieldAfterUnfocus);
    if (widget.focusNode == null) {
      focusNode.dispose();
    }
    super.dispose();
  }

  void _validateFieldAfterUnfocus() {
    if (!focusNode.hasFocus) {
      if (widget.validator != null) {
        final errorMessage = widget.validator!(widget.controller?.text);
        if (errorMessage != null) {
          this.errorMessage = errorMessage;
          setState(() {});
        }
      }
    } else {
      errorMessage = null;
      setState(() {});
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  Color getBackgroundColor() {
    if (focusNode.hasFocus && errorMessage == null) {
      return AppColors.primaryColor;
    }
    if (errorMessage != null) {
      return AppColors.error;
    }
    return Color(0xffD1D5DB);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null) ...[widget.title!, Gap(3)],
        ListenableBuilder(
          listenable: focusNode,
          builder: (context, _) {
            return Container(
              // height: 46,
              width: double.infinity,
              padding: EdgeInsets.all(1.5),
              decoration: BoxDecoration(
                color: getBackgroundColor(),
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  if (focusNode.hasFocus)
                    BoxShadow(
                      color: AppColors.primaryColor,
                      offset: Offset(0, 0),
                      blurRadius: 5,
                      spreadRadius: 0,
                    ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8 - 1.5),
                child: TextFormField(
                  minLines: widget.minlines ?? 1,
                  maxLines: widget.maxlines ?? 1,
                  maxLength: widget.maxLength,
                  obscureText: widget.obsureText,
                  controller: widget.controller,
                  keyboardType: widget.keyboardType,
                  cursorHeight: 16,

                  onTapOutside: (event) {
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                  autovalidateMode:
                      widget.autovalidateMode ?? AutovalidateMode.onUnfocus,
                  focusNode: focusNode,
                  style: AppText.bodyBase,
                  decoration: InputDecoration(
                    // isDense: true,
                    prefixIconConstraints: widget.prefixIcon != null
                        ? BoxConstraints(maxWidth: 40, maxHeight: 40)
                        : null,
                    suffixIconConstraints: widget.prefixIcon != null
                        ? BoxConstraints(maxWidth: 40, maxHeight: 40)
                        : null,
                    prefixIcon: widget.prefixIcon != null
                        ? Container(
                            alignment: .center,
                            child: widget.prefixIcon,
                          )
                        : null,
                    suffixIcon: widget.suffixIcon != null
                        ? Container(
                            alignment: .center,
                            child: widget.suffixIcon,
                          )
                        : null,
                    hintStyle: AppText.bodyBase.copyWith(
                      color: Color(0xff9CA3AF),
                    ),
                    hintText: widget.hintText,
                    border: InputBorder.none,
                    fillColor: Color(0xffF3F4F6),
                    filled: true,
                  ),
                ),
              ),
            );
          },
        ),
        if (errorMessage != null) ...[
          Gap(7),
          Row(
            spacing: 3,
            children: [
              Icon(Icons.warning_rounded, color: AppColors.error, size: 16),
              Text(
                errorMessage!,
                style: AppText.tinyText.copyWith(color: AppColors.error),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
