import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class GoogleButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  const GoogleButton({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 46,
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xffBABABA)),
          borderRadius: BorderRadius.circular(50),
        ),
        child: Row(
          spacing: 17,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset('assets/svgs/google.svg'),
            Text(
              title,
              style: TextStyle(
                color: Color(0xff4D4D4D),
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
