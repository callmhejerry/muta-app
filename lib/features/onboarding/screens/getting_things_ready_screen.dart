import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/home/presentation/screens/home_screen.dart';

class GettingThingsReadyScreen extends StatefulWidget {
  static const name = 'getting-things-ready';
  static const path = '/getting-things-ready';
  const GettingThingsReadyScreen({super.key});

  @override
  State<GettingThingsReadyScreen> createState() =>
      _GettingThingsReadyScreenState();
}

class _GettingThingsReadyScreenState extends State<GettingThingsReadyScreen> {
  final quotes = [
    'Consistency is the real flex',
    'Sweat is just fat crying!',
    "Progress over perfection, don't stop!",
    "it's not a destination, it's a journey",
  ];
  final circlePos = [
    Pos.topLeft(),
    Pos.topRight(),
    Pos.bottomLeft(),
    Pos.bottomLeft(),
  ];
  final rectPos = [
    Pos.topRight(),
    Pos.bottomRight(),
    Pos.bottomRight(),
    Pos.topLeft(),
  ];
  final crossPos = [
    Pos.bottomLeft(),
    Pos.topLeft(),
    Pos.topRight(),
    Pos.bottomRight(),
  ];
  final kitePos = [
    Pos.bottomRight(),
    Pos.bottomLeft(),
    Pos.topLeft(),
    Pos.topRight(),
  ];

  final ValueNotifier<int> _indexNotifier = ValueNotifier(0);
  final ValueNotifier<int> _quoteIndexNotifier = ValueNotifier(0);
  late Timer _timer;
  late Timer _quoteTimer;

  // TODO: REMOVE THIS LATER
  late Timer navigationTimer;

  bool move = false;

  @override
  void initState() {
    super.initState();

    // TODO: REMOVE THIS LATER
    navigationTimer = Timer(Duration(seconds: 3), () {
      context.goNamed(HomeScreen.name);
    });
    _timer = Timer.periodic(Duration(milliseconds: 550), (timer) {
      final index = timer.tick % 4;
      _indexNotifier.value = index;
    });
    _quoteTimer = Timer.periodic(Duration(milliseconds: 1500), (timer) {
      final index = timer.tick % quotes.length;
      _quoteIndexNotifier.value = index;
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _indexNotifier.dispose();
    _quoteIndexNotifier.dispose();
    _quoteTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          move = !move;
        });
      },
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: [
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4,
                  children: [
                    SvgPicture.asset(
                      'assets/logo/app_logo.svg',
                      height: 20,
                      width: 29,
                    ),
                    SvgPicture.asset(
                      'assets/logo/app_logo_long.svg',
                      width: 120,
                      height: 28,
                    ),
                  ],
                ),
                Spacer(),
                Text("We're getting things ready...", style: AppText.bodyLarge),
                Gap(12),
                Text(
                  "Please hold on a little bit, we’re setting the best plan for you, according to your input",
                  textAlign: TextAlign.center,
                  style: AppText.smallText,
                ),
                Spacer(),
                SizedBox(
                  height: 165,
                  width: 165,
                  child: ValueListenableBuilder(
                    valueListenable: _indexNotifier,
                    builder: (context, index, _) {
                      final circlePos = this.circlePos[index];
                      final rectPos = this.rectPos[index];
                      final crossPos = this.crossPos[index];
                      final kitePos = this.kitePos[index];
                      return Stack(
                        children: [
                          AnimatedPositioned(
                            duration: Duration(milliseconds: 300),
                            top: circlePos.top,
                            right: circlePos.right,
                            child: SvgPicture.asset('assets/svgs/circle.svg'),
                          ),
                          AnimatedPositioned(
                            top: rectPos.top,
                            duration: Duration(milliseconds: 300),
                            right: rectPos.right,

                            child: SvgPicture.asset('assets/svgs/rect.svg'),
                          ),
                          AnimatedPositioned(
                            duration: Duration(milliseconds: 300),
                            right: crossPos.right,

                            top: crossPos.top,
                            child: SvgPicture.asset('assets/svgs/cross.svg'),
                          ),
                          AnimatedPositioned(
                            duration: Duration(milliseconds: 300),
                            right: kitePos.right,
                            top: kitePos.top,
                            child: SvgPicture.asset('assets/svgs/kite.svg'),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                Spacer(),
                Container(
                  height: 38,
                  width: 285,
                  color: Color(0xffE7F2FE),
                  transform: Matrix4.skewX(-0.4),
                  child: ValueListenableBuilder(
                    valueListenable: _quoteIndexNotifier,

                    builder: (context, index, _) {
                      return Center(
                        child: AnimatedSwitcher(
                          duration: Duration(milliseconds: 1000),
                          transitionBuilder:
                              (child, animation) => FadeTransition(
                                opacity: animation,
                                child: child,
                              ),
                          child: Text(
                            quotes[index],
                            style: TextStyle(
                              fontStyle: FontStyle.italic,
                              color: Color(0xff4B5563),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class Pos {
  final double? top;
  final double? right;

  Pos.topRight() : top = 0, right = 0;
  Pos.topLeft() : top = 0, right = 165 - 73;
  Pos.bottomRight() : top = 165 - 73, right = 0;
  Pos.bottomLeft() : top = 165 - 73, right = 165 - 73;
}
