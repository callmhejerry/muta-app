import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_screen_bloc/workout_screen_bloc.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_screen_bloc/workout_screen_state.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_category_screen.dart';

class WorkoutPlansCategoriesSection extends StatelessWidget {
  const WorkoutPlansCategoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WorkoutScreenBloc, WorkoutScreenBlocState>(
      buildWhen: (p, n) => p.categories != n.categories,
      builder: (context, state) {
        final c = state.categories;
        Widget child;
        switch (c.status) {
          case StateStatus.loading:
            child = const SizedBox(
              height: 120,
              child: Center(child: CircularProgressIndicator()),
            );
            break;
          case StateStatus.error:
            child = Row(
              children: [
                const Expanded(child: Text('Failed to load categories.')),
                TextButton(
                  onPressed:
                      () => context.read<WorkoutScreenBloc>().onRetry(
                        'categories',
                      ),
                  child: const Text('Retry'),
                ),
              ],
            );
            break;
          case StateStatus.success:
            final cats = c.data!;
            child = GridView.builder(
              shrinkWrap: true,
              itemCount: cats.length,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisExtent: 39,
                mainAxisSpacing: 13,
              ),
              itemBuilder: (context, index) {
                final category = cats[index];
                return InkWell(
                  onTap: () {
                    WorkoutCategoryScreen.goTo(
                      context,
                      categoryName: category.title,
                      categoryId: category.id,
                    );
                  },
                  child: Container(
                    height: 39,
                    decoration: BoxDecoration(
                      color: Color(0xffE5E7F3),
                      borderRadius: BorderRadius.circular(7),
                      border: Border.all(color: Color(0xffD1D5DB)),
                    ),
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(vertical: 11),
                    child: FittedBox(
                      child: Text(category.title, style: AppText.tinyText),
                    ),
                  ),
                );
              },
            );
            break;
          default:
            child = const SizedBox.shrink();
            break;
        }

        if (c.data == null || c.data!.isEmpty) {
          return SliverToBoxAdapter(child: SizedBox.shrink());
        } else {
          return SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Categories',
                    style: AppText.smallText.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  child,
                  const SizedBox(height: 20),
                ],
              ),
            ),
          );
        }
      },
    );
  }
}
