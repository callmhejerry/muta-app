import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart' show StateStatus;
import 'package:muta_app/user_app/features/muta_store/bloc/product_category_bloc/product_category_bloc_state.dart';
import 'package:muta_app/user_app/features/muta_store/data/respository/product_repository.dart';

class ProductCategoryBloc extends Cubit<ProductCategoryBlocState> {
  final ProductRepository productRepository;
  ProductCategoryBloc({required this.productRepository})
    : super(
        ProductCategoryBlocState(
          products: List.empty(),
          stateStatus: StateStatus.initial,
          errorMessage: null,
        ),
      );

  Future<void> getProductsByCategory({required String categoryId}) async {
    if (state.stateStatus == StateStatus.loading) return;
    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));
      final products = await productRepository.getAllProducts(
        categoryId: categoryId,
      );
      emit(
        state.copyWith(products: products, stateStatus: StateStatus.success),
      );
    } catch (e) {
      emit(
        state.copyWith(
          stateStatus: StateStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
