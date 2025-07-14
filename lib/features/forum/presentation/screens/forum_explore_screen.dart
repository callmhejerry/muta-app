import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/custom_popup_menu.dart';
import 'package:muta_app/features/forum/presentation/screens/forum_screen.dart';
import 'package:muta_app/features/forum/presentation/widgets/categories_popup_menu.dart';
import 'package:muta_app/features/forum/presentation/widgets/filter_popup_menu.dart';
import 'package:muta_app/features/forum/presentation/widgets/forum_card.dart';
import 'package:muta_app/features/forum/presentation/widgets/sort_popup_menu.dart';

class ForumExploreScreen extends StatefulWidget {
  static const name = 'forum-explore';
  static const path = '/forum-explore';
  const ForumExploreScreen({super.key});

  @override
  State<ForumExploreScreen> createState() => _ForumExploreScreenState();
}

class _ForumExploreScreenState extends State<ForumExploreScreen> {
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
                  Text('Forum', style: AppText.bodyLarge),
                  Spacer(),
                  Row(
                    spacing: 20,
                    children: [
                      InkWell(
                        onTap: () {},
                        child: SvgPicture.asset('assets/svgs/add.svg'),
                      ),
                      CustomPopupMenu(
                        popupMenuController: CustomPopupMenuController(),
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
                        content: FilterPopupMenu(),
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: SvgPicture.asset('assets/svgs/filter.svg'),
                        ),
                      ),
                      CustomPopupMenu(
                        popupMenuController: CustomPopupMenuController(),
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
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: SizedBox(
                        height: 40,
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Search forums',
                            hintStyle: AppText.bodyBase.copyWith(
                              color: Color(0xff9CA3AF),
                            ),
                            prefixIcon: SvgPicture.asset(
                              'assets/svgs/search.svg',
                              fit: BoxFit.scaleDown,
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 7,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide(
                                color: Color(0xffD1D5DB),
                                width: 1,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SliverGap(16),
                  SliverToBoxAdapter(
                    child: CustomPopupMenu(
                      popupMenuController: CustomPopupMenuController(),
                      relativePosition: Offset(20, 35), // Fixed position
                      width: 176,
                      height: 246,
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
                      content: CategoriesPopupMenu(),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Row(
                          children: [
                            Text(
                              'Popular Forums',
                              style: AppText.smallText.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Icon(Icons.keyboard_arrow_down),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SliverGap(8),
                  SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    sliver: SliverGrid.builder(
                      itemCount: 4,
                      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 165,
                        crossAxisSpacing: 20,
                        mainAxisSpacing: 20,
                        mainAxisExtent: 235,
                      ),
                      itemBuilder: (context, index) {
                        return ForumCard(
                          onTap: () {
                            context.pushNamed(ForumScreen.name);
                          },
                        );
                      },
                    ),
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
    );
  }
}
