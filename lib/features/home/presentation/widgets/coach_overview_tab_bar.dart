import 'package:flutter/material.dart';

class CoachOverviewTabBar extends StatelessWidget {
  final ValueNotifier<int> tabBarController;
  final List<String> tabs;

  const CoachOverviewTabBar({
    super.key,
    required this.tabBarController,
    required this.tabs,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: tabBarController,
      builder: (context, selectedIndex, child) {
        return Container(
          padding: .all(6),
          child: SizedBox(
            height: 36,
            width: .infinity,
            child: Stack(
              children: [
                AnimatedAlign(
                  curve: Curves.fastOutSlowIn,
                  alignment: Alignment(
                    (selectedIndex * (2 / (tabs.length - 1))) - 1.0,
                    0,
                  ),
                  duration: Durations.long2,
                  child: FractionallySizedBox(
                    widthFactor: 1 / tabs.length,
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xff4B5563),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
                Row(
                  spacing: 8,
                  children: List.generate(tabs.length, (index) {
                    return Expanded(
                      child: GestureDetector(
                        behavior: .opaque,
                        onTap: () {
                          tabBarController.value = index;
                        },
                        child: Center(
                          child: AnimatedDefaultTextStyle(
                            curve: Curves.fastOutSlowIn,
                            duration: Durations.long2,
                            style: TextStyle(
                              color: selectedIndex == index
                                  ? Colors.white
                                  : Color(0xff737373),
                            ),
                            child: Text(tabs[index]),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
