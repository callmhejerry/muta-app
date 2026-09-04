import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/int_extention.dart';
import 'package:muta_app/user_app/features/diet/bloc/recommend_diet_bloc/recommend_diet_bloc.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/diet_plan_entity.dart';
import 'package:muta_app/user_app/features/diet/presentation/routes/coach_diet_route.dart';

import '../../../../../core/utils/app_config.dart';
import '../routes/diet_route.dart';

class DietCard extends StatelessWidget {
  final DietPlanEntity dietPlanEntity;
  const DietCard({super.key, required this.dietPlanEntity});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(7),
      onTap: () {
        if (AppConfig.userType == .coach) {
          context.read<RecommendDietPlanBloc>().setDietId(dietPlanEntity.id);
          CoachDietDetailsRoute($extra: dietPlanEntity).push(context);
        } else {
          DietDetailsRoute($extra: dietPlanEntity).push(context);
        }
      },
      child: Container(
        width: 280,
        height: 147,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(7)),
        child: Stack(
          children: [
            Positioned(
              height: 271,
              width: 504,
              left: -122,
              top: -88,
              child: dietPlanEntity.image == null
                  ? Image.asset(
                      'assets/images/food.jpg',
                      fit: BoxFit.cover,
                      color: Colors.black,
                      colorBlendMode: BlendMode.plus,
                    )
                  : CachedNetworkImage(
                      imageUrl: dietPlanEntity.image!,
                      fit: BoxFit.cover,
                      color: Colors.black,
                      errorWidget: (context, url, error) => Image.asset(
                        'assets/images/food.jpg',
                        fit: BoxFit.cover,
                        color: Colors.black,
                        colorBlendMode: BlendMode.plus,
                      ),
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
                      dietPlanEntity.planTitle,
                      style: AppText.bodyBase.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Gap(4),
                    Text(
                      '${dietPlanEntity.category.title} • ${dietPlanEntity.calories} kcal/day',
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
                          children: List.generate(dietPlanEntity.tags.length, (
                            index,
                          ) {
                            final tag = dietPlanEntity.tags[index];
                            return DietCardChip(tag: tag);
                          }),
                        ),
                      ),
                    ),
                    Gap(16.5),
                    Row(
                      spacing: 10,
                      children: [
                        Row(
                          spacing: 4,
                          children: [
                            SvgPicture.asset('assets/svgs/users.svg'),
                            Text(
                              '${dietPlanEntity.users.formatNumber()} users',
                              style: AppText.tinyText.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          spacing: 4,
                          children: [
                            Icon(
                              Icons.star_rounded,
                              color: Colors.white,
                              size: 18,
                            ),
                            Text(
                              '${dietPlanEntity.rating} rated',
                              style: AppText.tinyText.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DietCardChip extends StatelessWidget {
  final String tag;
  const DietCardChip({super.key, required this.tag});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 21,
      padding: EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white),
        borderRadius: BorderRadius.circular(40),
      ),
      child: Center(
        child: Text(
          tag,
          style: AppText.tinyText.copyWith(fontSize: 10, color: Colors.white),
        ),
      ),
    );
  }
}
