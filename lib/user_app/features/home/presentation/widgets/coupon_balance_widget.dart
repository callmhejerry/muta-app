import 'package:flutter/material.dart';

import '../../../../../core/theme/app_text.dart';
import '../../../../../core/utils/int_extention.dart';

class CouponBalanceWidget extends StatelessWidget {
  final VoidCallback? onRefresh;
  final num balance;
  const CouponBalanceWidget({super.key, required this.balance, this.onRefresh});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: .symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: .circular(12),
        border: .all(color: Color(0xffCCCCCC)),
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Align(
            alignment: .centerRight,
            child: InkWell(
              onTap: onRefresh,
              child: Row(
                spacing: 3,
                mainAxisSize: .min,
                children: [
                  Icon(Icons.repeat, size: 12, color: Color(0xff808080)),
                  Text(
                    "Refresh",
                    style: TextStyle(fontSize: 11, color: Color(0xff808080)),
                  ),
                ],
              ),
            ),
          ),
          Column(
            spacing: 2,
            crossAxisAlignment: .start,
            children: [
              Row(
                spacing: 8,
                children: [
                  Text(
                    "Coupon Balance",
                    style: AppText.smallText.copyWith(color: Color(0xff808080)),
                  ),
                  Icon(
                    Icons.visibility_outlined,
                    size: 16,
                    color: Color(0xff808080),
                  ),
                ],
              ),
              Text(
                balance.formatToNaira(),
                style: AppText.h3.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 24,
                  color: Color(0xff1A1A1A),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
