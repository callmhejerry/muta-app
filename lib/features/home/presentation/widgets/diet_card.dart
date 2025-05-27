import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_text.dart';

class DietCard extends StatelessWidget {
  const DietCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(7)),
      child: Stack(
        children: [
          Positioned(
            height: 271,
            width: 504,
            left: -122,
            top: -88,
            child: Image.asset(
              'assets/images/food.jpg',
              fit: BoxFit.cover,
              color: Colors.black,
              colorBlendMode: BlendMode.plus,
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withValues(alpha: 1),
                    Colors.black.withValues(alpha: 0),
                  ],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xff060f48).withValues(alpha: .82),
                    Color(0xff060f48).withValues(alpha: 0),
                  ],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Padding(
              padding: EdgeInsets.only(top: 16, left: 20, right: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Lean Muscle Meal Plan',
                    style: AppText.bodyBase.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Gap(4),
                  Text(
                    'High-protein, low-carb • 1500 kcal/day',
                    style: AppText.tinyText.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Gap(13),
                  Flexible(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        spacing: 10,
                        children: List.generate(3, (index) {
                          return DietCardChip();
                        }),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DietCardChip extends StatelessWidget {
  const DietCardChip({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white),
        borderRadius: BorderRadius.circular(40),
      ),
      child: Text(
        'Weight Gain',
        style: AppText.tinyText.copyWith(fontSize: 10, color: Colors.white),
      ),
    );
  }
}
