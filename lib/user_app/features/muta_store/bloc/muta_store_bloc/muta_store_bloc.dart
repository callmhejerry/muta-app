import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/user_app/features/muta_store/bloc/muta_store_bloc/muta_store_bloc_state.dart';
import 'package:muta_app/user_app/features/muta_store/data/respository/product_repository.dart';

class MutaStoreBloc extends Cubit<MutaStoreBlocState> {
  final ProductRepository productRepository;
  MutaStoreBloc({required this.productRepository})
    : super(MutaStoreInitialState());

  int pageSize = 1;
  bool hasMore = true;

  Future<void> getProductsAndCategories({bool force = false}) async {
    if (!force && state is MutaStoreLoadingState) return;
    try {
      if (!force && state is! MutaStoreLoadedState) {
        emit(MutaStoreLoadingState());
      }

      final products = await productRepository.getAllProducts(
        limit: 6,
        page: 1,
      );
      final categories = await productRepository.getProductCategories();

      hasMore = products.length == 6;
      pageSize++;

      emit(
        MutaStoreLoadedState(
          categories: categories,
          products: products,
          state: StateStatus.initial,
          hasMore: hasMore,
        ),
      );
    } catch (e) {
      emit(MutaStoreErrorState(error: e, errorMessage: e.toString()));
    }
  }

  Future<void> refreshStore() async {
    pageSize = 1;
    hasMore = true;
    emit(MutaStoreLoadingState());
    await getProductsAndCategories(force: true);
  }

  Future<void> getMoreProducts() async {
    if (state is MutaStoreLoadedState) {
      if ((state as MutaStoreLoadedState).state == StateStatus.loading) return;
      try {
        final previousProducts = (state as MutaStoreLoadedState).products;
        final categories = (state as MutaStoreLoadedState).categories;

        emit(
          MutaStoreLoadedState(
            categories: categories,
            products: previousProducts,
            state: StateStatus.loading,
            hasMore: hasMore,
          ),
        );

        final moreProducts = await productRepository.getAllProducts(
          limit: 6,
          page: pageSize,
        );

        hasMore = moreProducts.length == 6;
        pageSize++;

        previousProducts.addAll(moreProducts);

        emit(
          MutaStoreLoadedState(
            categories: categories,
            products: previousProducts,
            state: StateStatus.success,
            hasMore: hasMore,
          ),
        );
      } catch (e, stackTrace) {
        final products = (state as MutaStoreLoadedState).products;
        final categories = (state as MutaStoreLoadedState).categories;

        emit(
          MutaStoreLoadedState(
            categories: categories,
            products: products,
            hasMore: hasMore,
            state: StateStatus.initial,
          ),
        );
        showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
      }
    }
  }
}
