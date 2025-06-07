import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/forum/presentation/widgets/forum_tab_controller.dart';

class ForumTab {
  final String icon;
  final String title;
  final int? count;

  const ForumTab({
    required this.icon,
    required this.title,
    required this.count,
  });
}

class ForumTabBar extends StatelessWidget {
  final List<ForumTab> forumTabs;
  final ForumTabController forumTabController;
  const ForumTabBar({
    super.key,
    required this.forumTabs,
    required this.forumTabController,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 34,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 0),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          final tab = forumTabs[index];
          return ListenableBuilder(
            listenable: forumTabController,
            builder: (context, _) {
              bool isSelected = forumTabController.selectedIndex == index;
              return InkWell(
                borderRadius: BorderRadius.circular(50),
                onTap: () {
                  forumTabController.selectIndex(index);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6.5),
                  decoration: BoxDecoration(
                    color: isSelected ? Color(0xffB9D8FC) : Colors.white,
                    border:
                        !isSelected
                            ? Border.all(
                              color: AppColors.primaryColor,
                              width: 1,
                            )
                            : null,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Row(
                    spacing: 10,
                    children: [
                      SvgPicture.asset(
                        tab.icon,
                        colorFilter: ColorFilter.mode(
                          isSelected ? Colors.black : AppColors.primaryColor,
                          BlendMode.srcIn,
                        ),
                      ),
                      Text(
                        tab.title,
                        style: AppText.smallText.copyWith(
                          fontWeight: FontWeight.w600,
                          color:
                              isSelected
                                  ? Colors.black
                                  : AppColors.primaryColor,
                        ),
                      ),
                      if (tab.count != null && tab.count! > 0)
                        Badge.count(
                          count: tab.count!,
                          textColor:
                              isSelected ? Colors.white : Color(0xff4397F7),
                          backgroundColor:
                              isSelected
                                  ? AppColors.primaryColor
                                  : Color(0xffD0e5FD),
                        ),
                    ],
                  ),
                ),
              );
            },
          );
        },
        separatorBuilder: (context, index) => Gap(16),
        itemCount: forumTabs.length,
      ),
    );
  }
}
