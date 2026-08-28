import 'package:flutter/material.dart';

class StatsCard extends StatelessWidget {
  final Widget icon;
  final String title;
  final String value;
  final String percentGrowth;

  const StatsCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.percentGrowth,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: .all(16),
      decoration: BoxDecoration(
        borderRadius: .circular(8),
        border: .all(color: Color(0xffE5E5E5)),
      ),
      child: Column(
        spacing: 14,
        crossAxisAlignment: .start,
        children: [
          SizedBox(height: 16, child: icon),
          Column(
            spacing: 4,
            crossAxisAlignment: .start,
            children: [
              SizedBox(
                height: 20,
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    height: 20 / 14,
                    color: Color(0xff737373),
                  ),
                ),
              ),
              SizedBox(
                height: 28,
                child: Text(
                  value,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: .bold,
                    height: 28 / 24,
                    color: Color(0xff0A0A0A),
                  ),
                ),
              ),
              Text(
                percentGrowth,
                style: TextStyle(
                  height: 16 / 12,
                  fontSize: 12,
                  color: Color(0xff369372),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
