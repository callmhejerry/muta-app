import 'dart:async';

import 'package:muta_app/core/enums/sort_order.dart';
import 'package:muta_app/user_app/features/muta_store/entities/product_entity.dart';

sealed class FavoriteProductBlocEvent {}

class FavoriteProductBlocEventGetFavoriteProducts
    extends FavoriteProductBlocEvent {
  Completer<List<ProductEntity>>? completer;
  FavoriteProductBlocEventGetFavoriteProducts({this.completer});
}

class FavoriteProductBlocEventGetMoreProducts
    extends FavoriteProductBlocEvent {}

class FavoriteProductBlocEventAddOrRemoveProductToFavorites
    extends FavoriteProductBlocEvent {
  final ProductEntity productEntity;
  final bool shouldAdd;
  FavoriteProductBlocEventAddOrRemoveProductToFavorites({
    required this.productEntity,
    required this.shouldAdd,
  });
}

class FavoriteProductBlocEventSortOrderByPrice
    extends FavoriteProductBlocEvent {
  final SortOrder sortOrder;
  FavoriteProductBlocEventSortOrderByPrice({required this.sortOrder});
}

class FavoriteProductBlocEventSortOrderByRating
    extends FavoriteProductBlocEvent {
  final SortOrder sortOrder;
  FavoriteProductBlocEventSortOrderByRating({required this.sortOrder});
}
