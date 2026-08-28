import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/user_app/features/diet/bloc/diet_screen_bloc/diet_screen_bloc.dart';
import 'package:muta_app/user_app/features/diet/bloc/diet_screen_bloc/diet_screen_state_m.dart';
import 'package:muta_app/user_app/features/diet/presentation/widgets/diet_card.dart';

class DietSearchScreenState extends StatelessWidget {
  final SearchMode state;
  final DietScreenBloc dietScreenBloc;
  final TextEditingController searchController;

  const DietSearchScreenState({
    super.key,
    required this.state,
    required this.dietScreenBloc,
    required this.searchController,
  });

  @override
  Widget build(BuildContext context) {
    return switch (state.results.status) {
      StateStatus.loading => SliverFillRemaining(
        child: Center(
          child: SpinKitFadingCircle(size: 24, color: AppColors.primaryColor),
        ),
      ),
      StateStatus.success => SliverPadding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
        sliver: SliverList.separated(
          itemBuilder: (context, index) {
            return DietCard(dietPlanEntity: state.results.items[index]);
          },
          separatorBuilder: (context, index) => Gap(20),
          itemCount: state.results.items.length,
        ),
      ),
      StateStatus.empty => SliverFillRemaining(
        child: Center(
          child: Text(
            'No results found for "${state.query}"',
            textAlign: TextAlign.center,
            style: AppText.bodyBase.copyWith(color: Colors.grey),
          ),
        ),
      ),
      StateStatus.error => SliverFillRemaining(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: Icon(Icons.replay),
                onPressed: () {
                  dietScreenBloc.searchForADietPlanByName(
                    name: searchController.text,
                  );
                },
              ),
              Text(
                'An error occurred while searching for\n"${state.query}"',
                textAlign: TextAlign.center,
                style: AppText.bodyBase.copyWith(color: Colors.red),
              ),
            ],
          ),
        ),
      ),
      _ => SliverToBoxAdapter(),
    };
  }
}
