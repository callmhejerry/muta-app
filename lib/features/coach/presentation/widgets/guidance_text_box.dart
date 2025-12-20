
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';


class GuidanceTextEdit extends StatelessWidget {
  final VoidCallback onTap;
  const GuidanceTextEdit({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Spacer(),
        InkWell(
          onTap: onTap,
          customBorder: CircleBorder(),
          child: Container(
            height: 41,
            width: 41,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryColor,
            ),
            child: Center(child: SvgPicture.asset('assets/svgs/pencil-1.svg')),
          ),
        ),
      ],
    );
  }
}

class GuidanceTextBox extends StatelessWidget {
  final VoidCallback onCancel;
  final VoidCallback? onSend;
  final TextEditingController controller;
  const GuidanceTextBox({
    super.key,
    required this.onCancel,
    required this.onSend,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        spacing: 10,
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              style: AppText.smallText,
              minLines: 4,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Start writing...",
                hintStyle: AppText.smallText.copyWith(color: Color(0xffC7C7C7)),
                filled: true,
                fillColor: Color(0xffF2F7FE),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: BorderSide(width: .8, color: Color(0xffC7C7C7)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: BorderSide(width: .8, color: Color(0xffC7C7C7)),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: onCancel,
                  customBorder: CircleBorder(),
                  child: Container(
                    height: 41,
                    width: 41,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xffD0E5FD),
                    ),
                    child: Center(child: Icon(Icons.close, size: 18)),
                  ),
                ),

                InkWell(
                  onTap: onSend,
                  customBorder: CircleBorder(),
                  child: Container(
                    height: 41,
                    width: 41,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primaryColor,
                    ),
                    child: Center(
                      child: SvgPicture.asset('assets/svgs/send.svg'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
