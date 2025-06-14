import 'package:flutter/material.dart';
import 'package:muta_app/core/theme/app_text.dart';

class CompletedPlanInfoWidget extends StatelessWidget {
  const CompletedPlanInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 17, horizontal: 20),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Color(0xffF9FFFC),
        border: Border.all(color: Color(0xffB4F5C7)),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Column(
        spacing: 14,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Diet Plans',
                style: AppText.smallText.copyWith(fontWeight: FontWeight.w600),
              ),
              Text(
                '30',
                style: TextStyle(
                  fontSize: 24,
                  height: 1.5,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff00B08B),
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Diet Plans',
                style: AppText.smallText.copyWith(fontWeight: FontWeight.w600),
              ),
              Text(
                '30',
                style: TextStyle(
                  fontSize: 24,
                  height: 1.5,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff00B08B),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
