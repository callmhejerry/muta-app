import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/chats/presentation/widgets/chat_screen_header.dart';

class ChatScreen extends StatelessWidget {
  static const name = 'chat';
  static const path = '/chat';
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ChatScreenHeader(),
            Expanded(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/chat-bg.png'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: ListView(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  children: [
                    SenderChatMessageBox(),
                    Gap(12),
                    ReceiverChatMessageBox(),
                  ],
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(vertical: 19, horizontal: 20),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: Color(0xffE5E7EB), width: 1),
                ),
              ),
              child: Row(
                spacing: 10,
                children: [
                  Expanded(
                    child: TextField(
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
                        constraints: BoxConstraints(maxHeight: 41),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide(
                            color: Color(0xffC7C7C7),
                            width: .8,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide(
                            color: Color(0xffC7C7C7),
                            width: .8,
                          ),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide(
                            color: Color(0xffC7C7C7),
                            width: .8,
                          ),
                        ),
                      ),

                      onTapOutside: (_) {
                        FocusManager.instance.primaryFocus?.unfocus();
                      },
                    ),
                  ),
                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primaryColor,
                    ),
                    child: Center(
                      child: SvgPicture.asset('assets/svgs/send.svg'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SenderChatMessageBox extends StatelessWidget {
  const SenderChatMessageBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * (327 / 390),
        ),
        padding: EdgeInsets.only(top: 8, bottom: 13, left: 13, right: 13),
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(8),
            topRight: Radius.circular(8),
            bottomLeft: Radius.circular(8),
          ),
        ),
        child: Column(
          spacing: 6,
          children: [
            Text(
              'Hi Coach Parker! I just joined the Lean Muscle Meal Plan. Not sure if I’m eating enough though',
              style: AppText.smallText.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  '12:30 PM, Jan 16th',
                  style: AppText.tinyText.copyWith(
                    color: Color(0xffB9D8FC),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ReceiverChatMessageBox extends StatelessWidget {
  const ReceiverChatMessageBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * (327 / 390),
        ),
        padding: EdgeInsets.only(top: 8, bottom: 13, left: 13, right: 13),
        decoration: BoxDecoration(
          color: Color(0xff2D4561),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(8),
            topRight: Radius.circular(8),
            bottomRight: Radius.circular(8),
          ),
        ),
        child: Column(
          spacing: 6,
          children: [
            Text(
              'Hi Coach Parker! I just joined the Lean Muscle Meal Plan. Not sure if I’m eating enough though',
              style: AppText.smallText.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  '12:30 PM, Jan 16th',
                  style: AppText.tinyText.copyWith(
                    color: Color(0xffB9D8FC),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
