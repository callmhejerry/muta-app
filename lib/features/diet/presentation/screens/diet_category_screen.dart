import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/utils/search_input_decoration.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/custom_popup_menu.dart';
import 'package:muta_app/features/diet/entities/diet_plan_entity.dart';
import 'package:muta_app/features/forum/presentation/widgets/sort_popup_menu.dart';
import 'package:muta_app/features/diet/presentation/widgets/diet_card.dart';

class DietCategoryScreen extends StatelessWidget {
  static const name = 'diet-category';
  static const path = 'diet-category';

  final String categoryName;
  const DietCategoryScreen({super.key, required this.categoryName});

  static goTo(BuildContext context, {required String categoryName}) {
    context.pushNamed(name, queryParameters: {'categoryName': categoryName});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back),
        ),
        title: Text(categoryName),
        actions: [
          CustomPopupMenu(
            relativePosition: Offset(-150, 35), // Fixed position
            width: 176,
            height: 275,
            backgroundColor: Colors.white,
            borderRadius: 7,
            border: Border.all(color: Color(0xffD1D5DB)),
            boxShadow: [
              BoxShadow(
                offset: Offset(0, 4),
                color: Colors.black.withValues(alpha: .16),
                blurRadius: 4,
              ),
            ],
            content: SortPopupMenu(),
            child: Padding(
              padding: const EdgeInsets.all(4.0),
              child: SvgPicture.asset('assets/svgs/sort.svg'),
            ),
          ),
          Gap(20),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              TextField(
                decoration: searchInputDecoration(hintText: 'Search meal'),
              ),
              Gap(20),
              Expanded(
                child: CustomScrollView(
                  slivers: [
                    SliverList.separated(
                      itemBuilder: (context, index) {
                        return DietCard(dietPlanEntity: DietPlanEntity.sample);
                      },
                      separatorBuilder: (context, index) => Gap(20),
                      itemCount: 4,
                    ),
                    SliverGap(20),
                    SliverToBoxAdapter(
                      child: Center(
                        child: AppSecondaryButton(
                          height: 41,
                          width: 102,
                          onTap: () {},
                          child: Text(
                            'Load more',
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.primaryColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SliverGap(20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
