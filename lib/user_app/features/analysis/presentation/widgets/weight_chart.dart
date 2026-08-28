import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/user_app/features/analysis/bloc/weight_trend_bloc/weight_trend_bloc.dart';
import 'package:muta_app/user_app/features/analysis/bloc/weight_trend_bloc/weight_trend_bloc_event.dart';

import '../../../../../core/theme/app_text.dart';
import '../../bloc/weight_trend_bloc/weight_trend_bloc_state.dart';
import '../../entities/weight_point_entity.dart';

class WeightTrendChart extends StatefulWidget {
  const WeightTrendChart({super.key});

  @override
  State<WeightTrendChart> createState() => _WeightTrendChartState();
}

class _WeightTrendChartState extends State<WeightTrendChart> {
  late final WeightTrendBloc weightTrendBloc;

  @override
  void initState() {
    super.initState();
    weightTrendBloc = context.read<WeightTrendBloc>();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WeightTrendBloc, WeightTrendBlocState>(
      builder: (context, state) {
        return Column(
          spacing: 10,
          crossAxisAlignment: .start,
          children: [
            Text(
              'Weight Trend',
              style: AppText.smallText.copyWith(fontWeight: FontWeight.w600),
            ),
            Opacity(
              opacity: state.stateStatus == .loading ? .5 : 1,
              child: AspectRatio(
                aspectRatio: 350 / 281,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: Colors.grey.shade200),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: .05),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildHeader(state),
                      const SizedBox(height: 12),
                      Expanded(child: _buildChartSection(state)),
                      const SizedBox(height: 22),
                      _buildLegend(
                        currentWeight: state.currentWeight,
                        previousWeight: state.previousWeight,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildHeader(WeightTrendBlocState state) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Weight Trend (kg)',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(2.4),
          decoration: BoxDecoration(
            color: Color(0xffF3F4F6),
            borderRadius: BorderRadius.circular(3.6),
          ),
          child: Row(
            children: WeightRange.values
                .map((range) => _buildTab(range, state.selectedRange == range))
                .toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildTab(WeightRange range, bool isSelected) {
    return InkWell(
      borderRadius: BorderRadius.circular(2.4),
      onTap: () {
        weightTrendBloc.add(ChangeWeightRangeEvent(range: range));
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 4.8, horizontal: 7.2),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(2.4),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 4,
                  ),
                ]
              : [],
        ),
        child: Text(
          range.toStringValue(),
          style: TextStyle(
            fontSize: 8,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  Widget _buildChartSection(WeightTrendBlocState state) {
    return SizedBox(
      child: Stack(
        children: [
          // The Chart
          WeightChart(
            data: state.dataPoints ?? [],
            selectedWeightRange: state.selectedRange,
          ),

          // The Floating Badge (+52%)
          // Positioned manually to match the visual "floating" effect
          if (state.growthPercentage != null)
            Positioned(
              top: 10,
              right: 80,
              child: _buildFloatingBadge(
                state.growthPercentage!.toStringAsFixed(0),
                state.trendDirection,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildFloatingBadge(String progress, String? trend) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
          decoration: BoxDecoration(
            color: switch (trend?.toLowerCase()) {
              "up" => const Color(0xff00C49A),
              "down" => Colors.red,
              _ => const Color(0xff00C49A),
            }, // Bright Green
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: switch (trend?.toLowerCase()) {
                  "up" => const Color(0xff00c49a).withValues(alpha: 0.6),
                  "down" => Colors.red.withValues(alpha: .6),
                  _ => const Color(0xff00c49a).withValues(alpha: 0.6),
                },
                blurRadius: 10,
                offset: const Offset(0, 0),
              ),
            ],
          ),
          child: Text(
            switch (trend?.toLowerCase()) {
              "up" => "$progress %",
              "down" => "$progress %",
              _ => "$progress %",
            },
            style: TextStyle(
              color: Color(0xffF9FFFC),
              fontWeight: .bold,
              fontSize: 11,
            ),
          ),
        ),

        switch (trend?.toLowerCase()) {
          "up" => SvgPicture.asset('assets/svgs/up-arrow.svg'),
          "down" => SvgPicture.asset('assets/svgs/down-arrow.svg'),
          _ => SizedBox(),
        },
      ],
    );
  }

  Widget _buildLegend({
    required double? currentWeight,
    required double? previousWeight,
  }) {
    return Row(
      spacing: 12,
      children: [
        Expanded(
          child: _buildLegendItem(
            const Color(0xFF1A237E),
            "Current weight ${currentWeight != null ? "– ${currentWeight.toStringAsFixed(1)} kg" : "- nill"}",
          ),
        ),

        Expanded(
          child: _buildLegendItem(
            const Color(0xFFC5CAE9),
            "Previous weight ${previousWeight != null ? "– ${previousWeight.toStringAsFixed(1)} kg" : "- nill"}",
          ),
        ),
      ],
    );
  }

  Widget _buildLegendItem(Color color, String text) {
    return Row(
      children: [
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 7),
        FittedBox(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Color(0xff4B5563),
            ),
          ),
        ),
      ],
    );
  }
}

// ------------------------------------------
// THE CHART WIDGET
// ------------------------------------------

class WeightChart extends StatelessWidget {
  final List<WeightPointEntity> data;
  final WeightRange selectedWeightRange;

  const WeightChart({
    super.key,
    required this.data,
    required this.selectedWeightRange,
  });

  @override
  Widget build(BuildContext context) {
    return LineChart(
      LineChartData(
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: 10,
          getDrawingHorizontalLine: (value) {
            return FlLine(
              color: Colors.grey.shade200,
              strokeWidth: 1,
              dashArray: [5, 5], // Dashed grid lines
            );
          },
        ),
        titlesData: FlTitlesData(
          show: true,
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 25,
              interval: switch (selectedWeightRange) {
                .oneYear =>
                  (data.length / 6).ceilToDouble() == 0
                      ? 1
                      : (data.length / 6).ceilToDouble(),
                .oneMonth =>
                  (data.length / 12).ceilToDouble() == 0
                      ? 1
                      : (data.length / 12).ceilToDouble(),
                .oneWeek =>
                  (data.length / 8).ceilToDouble() == 0
                      ? 1
                      : (data.length / 8).ceilToDouble(),
                .all =>
                  (data.length / 5).ceilToDouble() == 0
                      ? 1
                      : (data.length / 5).ceilToDouble(),
                .sixMonths =>
                  (data.length / 6).ceilToDouble() == 0
                      ? 1
                      : (data.length / 6).ceilToDouble(),
              }, // Show every day? Might get crowded.
              getTitlesWidget: (value, meta) {
                int index = value.toInt();

                DateTime? first = data.firstOrNull?.day;
                DateTime? last = data.lastOrNull?.day;
                Duration? duration = data.isEmpty
                    ? null
                    : last!.difference(first!);
                if (index >= 0 && index < data.length) {
                  // Return the label sent by the API (e.g., "Mon", "Dec", "2023")
                  return Padding(
                    padding: const EdgeInsets.only(top: 12.0, left: 5),
                    child: Text(
                      context.read<WeightTrendBloc>().getXAxisLabel(
                        date: data[index].day,
                        totalDuration: duration!,
                      ),
                      style: TextStyle(
                        fontWeight: value == 30 ? .bold : .normal,
                        color: value == 30
                            ? Color(0xff00128C)
                            : Color(0xff6D7280),
                        fontSize: 8,
                      ),
                    ),
                  );
                }
                return const Text('');
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: 10,
              reservedSize: 15,
              getTitlesWidget: (value, meta) {
                return FittedBox(
                  fit: .scaleDown,
                  alignment: .centerLeft,
                  child: Text(
                    value.toInt().toString(),
                    style: TextStyle(
                      color: Color(0xff6D7280),
                      // fontWeight: FontWeight.bold,
                      fontSize: 8,
                    ),
                    textAlign: TextAlign.left,
                  ),
                );
              },
            ),
          ),
        ),
        borderData: FlBorderData(show: false),

        maxY: 110,
        lineBarsData: [
          LineChartBarData(
            spots: data.asMap().entries.map((entry) {
              int index = entry.key; // 0, 1, 2...
              WeightPointEntity point = entry.value;
              return FlSpot(index.toDouble(), point.weight);
            }).toList(),
            isCurved: false,
            color: AppColors.tertiaryColor, // Deep Blue Line
            barWidth: 1.2,
            isStrokeCapRound: true,
            dotData: FlDotData(
              show: true,
              checkToShowDot: (spot, barData) {
                return spot.x == data.length - 1;
              },
              getDotPainter: (spot, percent, barData, index) {
                return BadgeDotPainter(
                  text: spot.y.toStringAsFixed(0),
                  radius: 26,
                  color: AppColors.tertiaryColor,
                  padding: .symmetric(horizontal: 4),
                  textStyle: TextStyle(
                    color: Colors.white,
                    fontWeight: .bold,
                    fontSize: 8,
                  ),
                );
              },
            ),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [.5, 1],
                colors: [
                  const Color(0xff6E7FF7).withValues(alpha: 0.5),
                  Colors.white.withValues(alpha: 0.0),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BadgeDotPainter extends FlDotPainter {
  final String text;
  final TextStyle textStyle;
  final Color color;
  final double radius;
  final EdgeInsets padding;

  /// Use this to shift the badge relative to the data point.
  /// e.g. Offset(0, -20) moves it up.
  final Offset offset;

  const BadgeDotPainter({
    required this.text,
    this.textStyle = const TextStyle(
      color: Color(0xffF9FFFC),
      fontWeight: FontWeight.bold,
      fontSize: 11,
    ),
    this.color = const Color(0xff00C49A),
    this.radius = 30.0,
    this.padding = const EdgeInsets.symmetric(
      horizontal: 8,
      vertical: 4,
    ), // Adjusted slightly for canvas rendering
    this.offset = Offset.zero,
  });

  // Helper to create the text painter for layout calculations
  TextPainter _createTextPainter() {
    final span = TextSpan(text: text, style: textStyle);
    final tp = TextPainter(
      text: span,
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
    );
    tp.layout();
    return tp;
  }

  @override
  void draw(Canvas canvas, FlSpot spot, Offset offsetInCanvas) {
    final textPainter = _createTextPainter();

    // 1. Calculate dimensions
    final width = textPainter.width + padding.horizontal;
    final height = textPainter.height + padding.vertical;

    // 2. Determine position (centered on the spot + user defined offset)
    final centerPos = offsetInCanvas + offset;
    final rect = Rect.fromCenter(
      center: centerPos,
      width: width,
      height: height,
    );
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(radius));

    // 4. Draw Background
    final bgPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    canvas.drawRRect(rrect, bgPaint);

    // 5. Draw Text
    // Center the text inside the rect
    final textOffset = Offset(
      rect.left + padding.left,
      rect.top +
          padding.top +
          (height - padding.vertical - textPainter.height) / 2,
    );
    textPainter.paint(canvas, textOffset);
  }

  @override
  Size getSize(FlSpot spot) {
    final tp = _createTextPainter();
    return Size(tp.width + padding.horizontal, tp.height + padding.vertical);
  }

  @override
  Color get mainColor => color;

  @override
  FlDotPainter lerp(FlDotPainter a, FlDotPainter b, double t) {
    if (a is BadgeDotPainter && b is BadgeDotPainter) {
      return BadgeDotPainter(
        text:
            b.text, // Usually text doesn't interpolate well, snapping to target
        textStyle: TextStyle.lerp(a.textStyle, b.textStyle, t) ?? b.textStyle,
        color: Color.lerp(a.color, b.color, t) ?? b.color,
        radius: lerpDouble(a.radius, b.radius, t) ?? b.radius,
        padding: EdgeInsets.lerp(a.padding, b.padding, t) ?? b.padding,
        offset: Offset.lerp(a.offset, b.offset, t) ?? b.offset,
      );
    }
    return b;
  }

  // Helper for lerp
  double? lerpDouble(double? a, double? b, double t) {
    if (a == null || b == null) return null;
    return a + (b - a) * t;
  }

  @override
  List<Object?> get props => [];
}
