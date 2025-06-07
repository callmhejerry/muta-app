import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';

class FitnessLevelCard extends StatelessWidget {
  final List<String> levelContent;
  final bool isSelected;
  final Color bg;
  final Color borderColor;
  final Color selectedColor;
  final String title;
  final String subTile;
  final VoidCallback onTap;

  const FitnessLevelCard({
    super.key,
    required this.levelContent,
    required this.isSelected,
    required this.bg,
    required this.selectedColor,
    required this.borderColor,
    required this.title,
    required this.subTile,
    required this.onTap,
  });

  const FitnessLevelCard.beginner({
    super.key,
    required this.levelContent,
    required this.isSelected,
    required this.onTap,
  }) : bg = const Color(0xffE6FBEC),
       title = 'Beginner',
       subTile = "New to working out or getting back after a break",
       borderColor = AppColors.secondaryColor30,
       selectedColor = AppColors.secondaryColor;

  const FitnessLevelCard.intermediate({
    super.key,
    required this.levelContent,
    required this.onTap,
    required this.isSelected,
  }) : bg = const Color(0xffFFF0EB),
       title = 'Intermediate',
       subTile = "Comfortable with basic workouts and ready to push further",
       borderColor = AppColors.accent30,
       selectedColor = AppColors.accentColor;

  const FitnessLevelCard.advance({
    super.key,
    required this.levelContent,
    required this.isSelected,
    required this.onTap,
  }) : bg = const Color(0xffE5E7F3),
       title = 'Advanced',
       subTile = "Consistent with workouts, ready for intense challenges",
       borderColor = AppColors.tertiaryColor30,
       selectedColor = AppColors.tertiaryColor;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(7),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: bg.withValues(alpha: isSelected ? 1 : .3),
          borderRadius: BorderRadius.circular(7),
          border: Border.all(color: borderColor, width: 1),
        ),
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(left: 24, right: 24, top: 16, bottom: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppText.bodyBase),
                  Text(
                    subTile,
                    style: AppText.smallText.copyWith(color: Color(0xff4B5563)),
                  ),
                ],
              ),
            ),
            Divider(color: borderColor, height: 0),
            Padding(
              padding: const EdgeInsets.only(
                bottom: 23,
                left: 18,
                top: 21,
                right: 24,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:
                          levelContent.map((level) {
                            return Row(
                              spacing: 4,
                              children: [
                                Text("•"),
                                Expanded(
                                  child: FittedBox(
                                    alignment: Alignment.centerLeft,
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      level,
                                      style: AppText.tinyText.copyWith(
                                        color: Color(0xff4B5563),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          }).toList(),
                    ),
                  ),
                  Gap(20),
                  if (isSelected)
                    Container(
                      height: 42,
                      width: 42,
                      decoration: BoxDecoration(
                        color: selectedColor,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.check, color: Colors.white),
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
