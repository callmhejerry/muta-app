import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:muta_app/core/theme/app_text.dart';

class DietScreen extends StatelessWidget {
  static const name = 'diet-screen';
  static const path = '/diet-screen';
  const DietScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Row(
                children: [
                  Text('Diet', style: AppText.bodyLarge),
                  Spacer(),
                  Row(
                    spacing: 20,
                    children: [
                      SvgPicture.asset('assets/svgs/add.svg'),
                      SvgPicture.asset('assets/svgs/filter.svg'),
                      SvgPicture.asset('assets/svgs/sort.svg'),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 7,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Color(0xffD1D5DB), width: 1),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
