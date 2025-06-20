import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/features/chats/presentation/screens/empty_chat_screen.dart';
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
                child: EmptyChatScreen(),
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
