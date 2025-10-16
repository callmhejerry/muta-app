import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:muta_app/core/theme/app_colors.dart';

class MessageInput extends StatelessWidget {
  const MessageInput({
    super.key,
    required this.messageController,
    required this.messageFocusNode,
    required this.onSend,
    required this.isLoading,
  });

  final TextEditingController messageController;
  final FocusNode? messageFocusNode;
  final VoidCallback onSend;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 19, horizontal: 20),
      child: Row(
        spacing: 10,
        children: [
          Expanded(
            child: TextField(
              controller: messageController,
              maxLines: 7,
              minLines: 1,
              style: TextStyle(
                color: AppColors.brandBlack,
                fontWeight: FontWeight.w500,
              ),
              decoration: InputDecoration(
                contentPadding: EdgeInsets.symmetric(
                  vertical: 11,
                  horizontal: 12,
                ),
                hintText: 'Write a message...',
                hintStyle: TextStyle(
                  color: Color(0xffC7C7C7),
                  fontWeight: FontWeight.w500,
                ),
                fillColor: Color(0xffF2F7FE),
                filled: true,
                isDense: true,
                // constraints: BoxConstraints(maxHeight: 41),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide(color: Color(0xffC7C7C7), width: .8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide(color: Color(0xffC7C7C7), width: .8),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide(color: Color(0xffC7C7C7), width: .8),
                ),
              ),
              focusNode: messageFocusNode,
              onTapOutside: (_) {
                // FocusManager.instance.primaryFocus?.unfocus();
              },
            ),
          ),
          InkWell(
            onTap: onSend,
            child: Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryColor,
              ),
              child: Center(
                child:
                    isLoading
                        ? SpinKitFadingCircle(color: Colors.white, size: 23)
                        : SvgPicture.asset('assets/svgs/send.svg'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
