import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/theme/app_text.dart';
import '../../../../../core/utils/int_extention.dart';

class CouponBalanceWidget extends StatelessWidget {
  final VoidCallback? onRefresh;
  final num balance;
  const CouponBalanceWidget({super.key, required this.balance, this.onRefresh});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => _CouponBalanceVisibilityCubit(),
      child: BlocBuilder<_CouponBalanceVisibilityCubit, bool>(
        builder: (context, isVisible) => _buildCard(context, isVisible),
      ),
    );
  }

  Widget _buildCard(BuildContext context, bool isVisible) {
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
                  IconButton(
                    tooltip: isVisible
                        ? 'Hide coupon balance'
                        : 'Show coupon balance',
                    onPressed: context
                        .read<_CouponBalanceVisibilityCubit>()
                        .toggle,
                    icon: Icon(
                      isVisible
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                    ),
                    iconSize: 16,
                    color: Color(0xff808080),
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
              Text(
                isVisible ? balance.formatToNaira() : '••••',
                semanticsLabel: isVisible ? null : 'Coupon balance hidden',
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

class _CouponBalanceVisibilityCubit extends Cubit<bool> {
  _CouponBalanceVisibilityCubit() : super(true);

  void toggle() => emit(!state);
}
