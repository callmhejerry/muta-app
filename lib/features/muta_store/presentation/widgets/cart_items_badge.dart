import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/features/muta_store/bloc/cart_bloc/cart_bloc.dart';
import 'package:muta_app/features/muta_store/bloc/cart_bloc/cart_bloc_state.dart';
import 'package:muta_app/features/muta_store/presentation/screen/cart_screen.dart';

class CartItemsBadge extends StatelessWidget {
  const CartItemsBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartBloc, CartState>(
      builder: (context, state) {
        return InkWell(
          onTap: () {
            switch (AppConfig.userType) {
              case .coach:
                context.pushNamed(CartScreen.coachName);
                break;
              default:
                context.pushNamed(CartScreen.name);
            }
          },
          child: Badge(
            isLabelVisible: state.items.isNotEmpty,
            backgroundColor: Colors.deepOrange,
            label: Text('${state.items.length}'),
            offset: Offset(3, 11),
            textStyle: TextStyle(
              color: Colors.white,
              fontSize: 8,
              fontWeight: FontWeight.w600,
            ),
            child: Icon(Icons.shopping_cart_outlined),
          ),
        );
      },
    );
  }
}
