import 'package:flutter/material.dart';
import 'package:muta_app/router/router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/user_app/features/muta_store/bloc/order_bloc/order_bloc.dart';
import 'package:muta_app/user_app/features/muta_store/bloc/order_bloc/order_bloc_state.dart';

import '../routes/muta_store_routes.dart';

class OrderItemsBadge extends StatelessWidget {
  const OrderItemsBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrderBloc, OrderBlocState>(
      builder: (context, state) {
        return InkWell(
          onTap: () {
            if (AppConfig.userType == UserType.coach) {
              const CoachOrderHistoryRoute().push(context);
            } else {
              const OrderHistoryRoute().push(context);
            }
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
