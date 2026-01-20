import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class PerformanceLineChart extends StatelessWidget {
  final List<(int, double)> thisWeeek;
  final List<(int, double)> lastWeek;
  const PerformanceLineChart({
    super.key,
    required this.lastWeek,
    required this.thisWeeek,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
        border: .all(color: Color(0xffE5E5E5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header Text
          const Text(
            'Performance Overview (Client Growth)',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              height: 20 / 14,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'This week vs last week',
            style: TextStyle(fontSize: 12, color: Color(0xff737373)),
          ),
          const SizedBox(height: 14),
          // The Chart
          AspectRatio(
            aspectRatio: 310 / 142,
            child: LineChart(
              LineChartData(
                // Max Y to match the interval of 7 (0, 7, 14, 21, 28)
                maxY: 30,
                minY: 0,

                // Touch/Tooltip behavior
                lineTouchData: LineTouchData(
                  handleBuiltInTouches: true,
                  touchTooltipData: LineTouchTooltipData(
                    getTooltipColor: (touchedSpot) =>
                        Colors.blueGrey.withValues(alpha: 0.8),
                  ),
                ),

                // Grid Configuration
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 7, // Matches the 0, 7, 14... scale
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: Colors.grey.withValues(alpha: 0.2),
                      strokeWidth: 1,
                      dashArray: [5, 5], // Dotted grid lines
                    );
                  },
                ),

                // Border Configuration
                borderData: FlBorderData(show: false),

                // Axis Title Configuration
                titlesData: FlTitlesData(
                  show: true,
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),

                  // Bottom Titles (Mon - Sun)
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30,
                      interval: 1,
                      getTitlesWidget: (value, meta) {
                        const style = TextStyle(
                          color: Color(0xff737373),

                          fontSize: 12,
                        );
                        Widget text;
                        switch (value.toInt()) {
                          case 0:
                            text = const Text('Mon', style: style);
                            break;
                          case 1:
                            text = const Text('Tue', style: style);
                            break;
                          case 2:
                            text = const Text('Wed', style: style);
                            break;
                          case 3:
                            text = const Text('Thu', style: style);
                            break;
                          case 4:
                            text = const Text('Fri', style: style);
                            break;
                          case 5:
                            text = const Text('Sat', style: style);
                            break;
                          case 6:
                            text = const Text('Sun', style: style);
                            break;
                          default:
                            text = const Text('', style: style);
                        }
                        return SideTitleWidget(meta: meta, child: text);
                      },
                    ),
                  ),

                  // Left Titles (0, 7, 14...)
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 7,
                      reservedSize: 40,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          value.toInt().toString(),
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                          textAlign: TextAlign.left,
                        );
                      },
                    ),
                  ),
                ),

                // The Line Data
                lineBarsData: [
                  // Line 1: Last Week (Grey, Dashed)
                  LineChartBarData(
                    spots: lastWeek
                        .map((point) => FlSpot(point.$1.toDouble(), point.$2))
                        .toList(),
                    isCurved: true,
                    color: Colors.grey,
                    barWidth: 2,
                    isStrokeCapRound: true,
                    dashArray: [5, 5], // Creates the dashed effect
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, barData, index) {
                        return FlDotCirclePainter(
                          radius: 3,
                          color: Colors.grey,
                          strokeWidth: 0,
                        );
                      },
                    ),
                  ),

                  // Line 2: This Week (Black, Solid)
                  LineChartBarData(
                    spots: thisWeeek
                        .map((point) => FlSpot(point.$1.toDouble(), point.$2))
                        .toList(),
                    isCurved: true,
                    color: Colors.black,
                    barWidth: 3,
                    isStrokeCapRound: true,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, barData, index) {
                        return FlDotCirclePainter(
                          radius: 4,
                          color: Colors.black,
                          strokeWidth: 0,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
