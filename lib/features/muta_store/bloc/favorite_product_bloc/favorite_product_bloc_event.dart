import 'package:muta_app/features/muta_store/entities/product_entity.dart';

sealed class FavoriteProductBlocEvent {}

class FavoriteProductBlocEventGetFavoriteProducts
    extends FavoriteProductBlocEvent {}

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
