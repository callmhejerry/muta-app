import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/features/muta_store/bloc/favorite_product_bloc/favorite_product_bloc.dart';
import 'package:muta_app/features/muta_store/bloc/favorite_product_bloc/favortite_product_bloc_state.dart';
import 'package:muta_app/features/muta_store/presentation/screen/favorite_screen.dart';

class FavoriteProductBadge extends StatelessWidget {
  const FavoriteProductBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoriteProductBloc, FavoriteProductBlocState>(
      builder: (context, state) {
        return InkWell(
          onTap: () {
            context.pushNamed(FavoriteProductScreen.name);
          },
          child: Badge(
            backgroundColor: Colors.deepOrange,
            isLabelVisible: state.favoriteProducts.isNotEmpty,
            label: Text('${state.favoriteProducts.length}'),
            offset: Offset(3, 11),
            textStyle: TextStyle(
              color: Colors.white,
              fontSize: 8,
              fontWeight: FontWeight.w600,
            ),
            child: Icon(Icons.favorite_outline),
          ),
        );
      },
    );
  }
}
