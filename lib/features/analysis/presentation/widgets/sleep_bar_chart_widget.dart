import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import 'package:muta_app/core/theme/app_colors.dart';

import 'package:muta_app/features/analysis/entities/sleep_log_entity.dart';

class SleepBarChart extends StatefulWidget {
  final List<SleepLogEntity> sleepData;
  final double barWidth;
  final double aspectRatio;
  final double reseveredSize;
  final double space;
  SleepBarChart({
    super.key,
    required this.sleepData,
    this.barWidth = 30,
    this.aspectRatio = 1,
    this.reseveredSize = 23 + 7,
    this.space = 7,
  });

  List<Color> get availableColors => const <Color>[AppColors.tertiaryColor];

  final Color barBackgroundColor = Color(0xffEAECF5);
  final Color barColor = AppColors.tertiaryColor;
  final Color touchedBarColor = AppColors.secondaryColor;

  @override
  State<StatefulWidget> createState() => BarChartSample1State();
}

class BarChartSample1State extends State<SleepBarChart> {
  final Duration animDuration = const Duration(milliseconds: 250);

  int touchedIndex = -1;

  bool isPlaying = false;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: widget.aspectRatio,

      child: BarChart(mainBarData(), duration: animDuration),
    );
  }

  BarChartGroupData makeGroupData(
    int x,
    double y, {
    bool isTouched = false,
    Color? barColor,

    List<int> showTooltips = const [],
  }) {
    barColor ??= widget.barColor;
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: isTouched ? y + 1 : y,
          color: isTouched ? AppColors.tertiaryColor : Color(0xff3341A3),
          width: widget.barWidth,
          borderSide:
              isTouched
                  ? BorderSide(color: AppColors.tertiaryColor)
                  : const BorderSide(color: Colors.white, width: 0),
          backDrawRodData: BackgroundBarChartRodData(
            show: true,
            toY: 24,
            color: Color(0xffB3B8DD),
          ),
        ),
      ],
      showingTooltipIndicators: showTooltips,
    );
  }

  List<DateTime> getCurrentWeekDates(DateTime today) {
    // weekday in Dart: Monday = 1, Sunday = 7
    int currentWeekday = today.weekday;

    // Start of week (Monday)
    DateTime startOfWeek = today.subtract(Duration(days: currentWeekday - 1));

    // Generate all 7 days
    return List.generate(7, (index) {
      return DateTime(
        startOfWeek.year,
        startOfWeek.month,
        startOfWeek.day + index,
      );
    });
  }

  List<BarChartGroupData> showingGroups() =>
      widget.sleepData.map((s) {
        final date = s.date;
        final hours = s.hours;

        return makeGroupData(date.weekday - 1, hours.toDouble());
      }).toList();

  BarChartData mainBarData() {
    return BarChartData(
      barTouchData: BarTouchData(
        touchTooltipData: BarTouchTooltipData(
          getTooltipColor: (_) => Colors.blueGrey,
          tooltipHorizontalAlignment: FLHorizontalAlignment.right,
          tooltipMargin: -10,
          getTooltipItem: (group, groupIndex, rod, rodIndex) {
            String weekDay;
            switch (group.x) {
              case 0:
                weekDay = 'Monday';
                break;
              case 1:
                weekDay = 'Tuesday';
                break;
              case 2:
                weekDay = 'Wednesday';
                break;
              case 3:
                weekDay = 'Thursday';
                break;
              case 4:
                weekDay = 'Friday';
                break;
              case 5:
                weekDay = 'Saturday';
                break;
              case 6:
                weekDay = 'Sunday';
                break;
              default:
                throw Error();
            }
            return BarTooltipItem(
              '$weekDay\n',
              const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
              children: <TextSpan>[
                TextSpan(
                  text: (rod.toY - 1).toStringAsFixed(1),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            );
          },
        ),
        touchCallback: (FlTouchEvent event, barTouchResponse) {
          setState(() {
            if (!event.isInterestedForInteractions ||
                barTouchResponse == null ||
                barTouchResponse.spot == null) {
              touchedIndex = -1;
              return;
            }
            touchedIndex = barTouchResponse.spot!.touchedBarGroupIndex;
          });
        },
      ),
      titlesData: FlTitlesData(
        show: true,
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        bottomTitles: AxisTitles(
          sideTitleAlignment: SideTitleAlignment.outside,
          sideTitles: SideTitles(
            showTitles: true,
            getTitlesWidget: getTitles,
            reservedSize: widget.reseveredSize,
          ),
        ),
        leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      ),
      borderData: FlBorderData(show: false),
      barGroups: showingGroups(),
      gridData: const FlGridData(show: false),
    );
  }

  Widget getTitles(double value, TitleMeta meta) {
    const style = TextStyle(
      color: Colors.black,
      fontWeight: FontWeight.w500,
      fontSize: 9,
    );
    Widget text;
    switch (value.toInt()) {
      case 0:
        text = const Text('M', style: style);
        break;
      case 1:
        text = const Text('T', style: style);
        break;
      case 2:
        text = const Text('W', style: style);
        break;
      case 3:
        text = const Text('T', style: style);
        break;
      case 4:
        text = const Text('F', style: style);
        break;
      case 5:
        text = const Text('S', style: style);
        break;
      case 6:
        text = const Text('S', style: style);
        break;
      default:
        text = const Text('', style: style);
        break;
    }
    return SideTitleWidget(meta: meta, space: widget.space, child: text);
  }

  // Future<dynamic> refreshState() async {
  //   setState(() {});
  //   await Future<dynamic>.delayed(
  //     animDuration + const Duration(milliseconds: 50),
  //   );
  //   if (isPlaying) {
  //     await refreshState();
  //   }
  // }
}
