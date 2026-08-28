import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/utils/load_wrappers.dart';
import 'package:muta_app/user_app/features/diet/bloc/diet_screen_bloc/diet_screen_bloc.dart';
import 'package:muta_app/user_app/features/diet/bloc/diet_screen_bloc/diet_screen_state_m.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/diet_plan_entity.dart';
import 'package:muta_app/user_app/features/diet/presentation/widgets/diet_card.dart';
import 'package:shimmer/shimmer.dart';

class DietPlanSection extends StatelessWidget {
  const DietPlanSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DietScreenBloc, DietScreenBlocState>(
      buildWhen: (p, n) => p.mode != n.mode,
      builder: (context, state) {
        final browse = state.mode as BrowseMode;
        final key = browse.currentKey;
        final cache = browse.feeds[key] ?? const PagingCache<DietPlanEntity>();

        if (cache.status == StateStatus.loading && cache.items.isEmpty) {
          return SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList.separated(
              itemCount: 4,
              itemBuilder: (context, index) {
                return Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Container(
                    width: 280,
                    clipBehavior: Clip.antiAlias,
                    height: 151,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(7),
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) => Gap(20),
            ),
          );
        }
        if (cache.status == StateStatus.error && cache.items.isEmpty) {
          return SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 50),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    cache.errorMessage ?? "Failed to load diet plans",
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                    ),
                    onPressed: () =>
                        context.read<DietScreenBloc>().onRetry('feed'),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }

        if (cache.items.isEmpty) {
          return SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 50),
              child: Center(child: Text('No Result found')),
            ),
          );
        }

        return SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverList.separated(
            itemCount: cache.items.length,
            itemBuilder: (context, index) {
              final dietPlans = cache.items[index];
              return SizedBox(
                height: 147,
                child: DietCard(dietPlanEntity: dietPlans),
              );
            },
            separatorBuilder: (context, index) => Gap(20),
          ),
        );
      },
    );
  }
}
