import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/features/muta_store/bloc/favorite_product_bloc/favorite_product_bloc_event.dart';
import 'package:muta_app/features/muta_store/bloc/favorite_product_bloc/favortite_product_bloc_state.dart';
import 'package:muta_app/features/muta_store/data/respository/product_repository.dart';
import 'package:rxdart/rxdart.dart';

EventTransformer<FavoriteProductBlocEventAddOrRemoveProductToFavorites>
debouncePerProduct<E extends FavoriteProductBlocEvent>(Duration d) {
  return (events, mapper) {
    // Group by productId so each product stream is debounced independently
    final grouped = events.groupBy((e) => e.productEntity.id);
    // For each product group: debounce -> map -> merge back
    return grouped.flatMap(
      (group) => group
          .debounceTime(d)
          .flatMap(mapper), // use flatMap so groups run concurrently
    );
  };
}

class FavoriteProductBloc
    extends Bloc<FavoriteProductBlocEvent, FavortiteProductBlocState> {
  ProductRepository productRepository;

  FavoriteProductBloc({required this.productRepository})
    : super(
        FavortiteProductBlocState(
          error: null,
          errorMessage: null,
          favoriteProducts: [],
          stateStatus: StateStatus.initial,
        ),
      ) {
    on<FavoriteProductBlocEventGetFavoriteProducts>(_getFavoriteProducts);

    on<FavoriteProductBlocEventAddOrRemoveProductToFavorites>(
      _addOrRemoveProductFromFavorites,
      transformer: debouncePerProduct(Duration(milliseconds: 500)),
    );
  }

  Future<void> _getFavoriteProducts(
    FavoriteProductBlocEventGetFavoriteProducts event,
    Emitter<FavortiteProductBlocState> emit,
  ) async {
    if (state.stateStatus == StateStatus.loading) return;

    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));
    } catch (e) {}
  }

  Future<void> _addOrRemoveProductFromFavorites(
    FavoriteProductBlocEventAddOrRemoveProductToFavorites event,
    Emitter<FavortiteProductBlocState> emit,
  ) async {
    final previousFavoriteValue = event.productEntity.isFavorite;
    try {
      if (event.shouldAdd) {
        event.productEntity.toggleFavorite(true);
        await productRepository.addProductToFavorite(
          productId: event.productEntity.id,
        );
      } else {
        event.productEntity.toggleFavorite(false);
        await productRepository.removeProductFromFavorite(
          productId: event.productEntity.id,
        );
      }
    } catch (e) {
      event.productEntity.toggleFavorite(previousFavoriteValue);
    }
  }
}
