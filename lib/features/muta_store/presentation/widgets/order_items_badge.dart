import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/features/muta_store/bloc/order_bloc/order_bloc.dart';
import 'package:muta_app/features/muta_store/bloc/order_bloc/order_bloc_state.dart';
import 'package:muta_app/features/muta_store/presentation/screen/order_history_screen.dart';

class OrderItemsBadge extends StatelessWidget {
  const OrderItemsBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrderBloc, OrderBlocState>(
      builder: (context, state) {
        return InkWell(
          onTap: () {
            context.pushNamed(switch (AppConfig.userType) {
              .coach => OrderHistoryScreen.coachName,
              _ => OrderHistoryScreen.name,
            });
          },
          child: Badge(
            isLabelVisible: state.orderItems.isNotEmpty,
            backgroundColor: Colors.deepOrange,
            label: Text('${state.orderItems.length}'),
            offset: Offset(5, 9),
            textStyle: TextStyle(
              color: Colors.white,
              fontSize: 8,
              fontWeight: FontWeight.w600,
            ),
            child: SvgPicture.asset('assets/svgs/order.svg'),
          ),
        );
      },
    );
  }
}
