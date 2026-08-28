import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/user_app/features/diet/bloc/diet_screen_bloc/diet_screen_bloc.dart';
import 'package:muta_app/user_app/features/diet/bloc/diet_screen_bloc/diet_screen_state_m.dart';
import 'package:muta_app/user_app/features/home/presentation/widgets/current_plan_card.dart';
import 'package:shimmer/shimmer.dart';

import '../routes/diet_route.dart';

class OngoingDietPlanSecion extends StatelessWidget {
  const OngoingDietPlanSecion({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DietScreenBloc, DietScreenBlocState>(
      buildWhen: (p, n) => p.ongoing != n.ongoing,
      builder: (context, state) {
        final o = state.ongoing;
        switch (o.status) {
          case StateStatus.loading:
            return SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 70,
                        height: 14,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(7),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        height: 106,
                        width: MediaQuery.sizeOf(context).width - 40,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(7),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            );
          case StateStatus.success:
            final items = o.data!;
            if (items.isEmpty) return const SliverToBoxAdapter();

            return SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (o.status == StateStatus.success &&
                        o.data!.isNotEmpty) ...[
                      Text(
                        "Continue Plan",
                        style: AppText.bodyBase.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Gap(8),
                    ],
                    SizedBox(
                      height: 107,
                      child: SizedBox(
                        height: 120,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            final dietPlanEntity = items[index];
                            final numberOfDays =
                                dietPlanEntity.mealPlans.length;
                            final completedDays = dietPlanEntity.daysCompleted;

                            final progressValue = numberOfDays == 0
                                ? 0.0
                                : (completedDays / numberOfDays);

                            return CurrentPlanCard(
                              progress: progressValue,
                              image: dietPlanEntity.dietPlan.image,

                              subTitle:
                                  '$completedDays days completed ($completedDays/$numberOfDays)',
                              title: dietPlanEntity.dietPlan.planTitle,
                              onTap: () {
                                DietDetailsRoute(
                                  $extra: dietPlanEntity.dietPlan,
                                ).push(context);
                              },
                            );
                          },
                          separatorBuilder: (context, index) => Gap(10),
                          itemCount: items.length,
                        ),
                      ),
                    ),
                    Gap(20),
                  ],
                ),
              ),
            );
          default:
            return SliverToBoxAdapter(child: SizedBox.shrink());
        }
      },
    );
  }
}
