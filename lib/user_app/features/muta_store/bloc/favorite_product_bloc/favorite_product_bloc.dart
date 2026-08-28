import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/sort_order.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/user_app/features/muta_store/bloc/favorite_product_bloc/favorite_product_bloc_event.dart';
import 'package:muta_app/user_app/features/muta_store/bloc/favorite_product_bloc/favortite_product_bloc_state.dart';
import 'package:muta_app/user_app/features/muta_store/data/respository/product_repository.dart';
import 'package:muta_app/user_app/features/muta_store/entities/product_entity.dart';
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
    extends Bloc<FavoriteProductBlocEvent, FavoriteProductBlocState> {
  ProductRepository productRepository;

  List<ProductEntity> favoriteProducts = [];

  FavoriteProductBloc({required this.productRepository})
    : super(
        FavoriteProductBlocState(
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
    on<FavoriteProductBlocEventSortOrderByPrice>(_sortOrderByPrice);
    on<FavoriteProductBlocEventSortOrderByRating>(_sortOrderByRating);
  }

  Future<void> _getFavoriteProducts(
    FavoriteProductBlocEventGetFavoriteProducts event,
    Emitter<FavoriteProductBlocState> emit,
  ) async {
    if (state.stateStatus == StateStatus.loading) return;
    await _loadFavoriteProducts(emit, completer: event.completer);
  }

  Future<dynamic> refreshFavorites() async {
    if (state.stateStatus == StateStatus.loading) return;
    final Completer<List<ProductEntity>> completer = Completer();
    add(FavoriteProductBlocEventGetFavoriteProducts(completer: completer));
    return completer.future;
  }

  Future<void> _loadFavoriteProducts(
    Emitter<FavoriteProductBlocState> emit, {
    Completer<List<ProductEntity>>? completer,
  }) async {
    emit(state.copyWith(stateStatus: StateStatus.loading));
    try {
      final favorites = await productRepository.getFavoriteProducts();
      favoriteProducts = favorites;
      if (completer != null) {
        completer.complete(favorites);
      }
      final status = favorites.isEmpty
          ? StateStatus.empty
          : StateStatus.success;
      emit(state.copyWith(favoriteProducts: favorites, stateStatus: status));
    } catch (e, stackTrace) {
      if (state.favoriteProducts.isNotEmpty) {
        showErrorMessage(
          e.toString(),
          title: "Failed to get favorite products",
          error: e,
          stackTrace: stackTrace,
        );
      }
      completer?.completeError(e);
      emit(
        state.copyWith(
          error: e,
          errorMessage: e.toString(),
          stateStatus: StateStatus.error,
        ),
      );
    }
  }

  Future<void> _addOrRemoveProductFromFavorites(
    FavoriteProductBlocEventAddOrRemoveProductToFavorites event,
    Emitter<FavoriteProductBlocState> emit,
  ) async {
    if (event.shouldAdd) {
      _addProductToFavorite(event.productEntity);
    } else {
      _removeProductFromFavorite(event.productEntity);
    }
    emit(state.copyWith(favoriteProducts: favoriteProducts));
  }

  Future<void> _addProductToFavorite(ProductEntity productEntity) async {
    try {
      favoriteProducts.add(productEntity);
      await productRepository.addProductToFavorite(productId: productEntity.id);
    } catch (e, stackTrace) {
      favoriteProducts.removeWhere((p) => p.id == productEntity.id);
      productEntity.toggleFavorite(false);
      showErrorMessage(
        e.toString(),
        title: "Failed to add ${productEntity.name} to favorites",
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  Future<void> _removeProductFromFavorite(ProductEntity productEntity) async {
    try {
      favoriteProducts.removeWhere((t) => t.id == productEntity.id);
      await productRepository.removeProductFromFavorite(
        productId: productEntity.id,
      );
    } catch (e, stackTrace) {
      favoriteProducts.add(productEntity);
      productEntity.toggleFavorite(true);
      showErrorMessage(
        e.toString(),
        title: "Failed to remove ${productEntity.name} from favorites",
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  void _sortOrderByPrice(
    FavoriteProductBlocEventSortOrderByPrice event,
    Emitter<FavoriteProductBlocState> emit,
  ) {
    favoriteProducts.sort((a, b) {
      if (event.sortOrder == SortOrder.asc) {
        return a.price.compareTo(b.price);
      }
      return b.price.compareTo(a.price);
    });
    emit(state.copyWith(favoriteProducts: favoriteProducts));
  }

  void _sortOrderByRating(
    FavoriteProductBlocEventSortOrderByRating event,
    Emitter<FavoriteProductBlocState> emit,
  ) {
    favoriteProducts.sort((a, b) {
      if (event.sortOrder == SortOrder.asc) {
        return a.productDetailsEntity.ratings.compareTo(
          b.productDetailsEntity.ratings,
        );
      }
      return b.productDetailsEntity.ratings.compareTo(
        a.productDetailsEntity.ratings,
      );
    });
    emit(state.copyWith(favoriteProducts: favoriteProducts));
  }
}
