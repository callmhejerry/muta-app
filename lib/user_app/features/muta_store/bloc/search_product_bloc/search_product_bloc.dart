import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/user_app/features/muta_store/bloc/search_product_bloc/search_product_bloc_state.dart';
import 'package:muta_app/user_app/features/muta_store/data/respository/product_repository.dart';

class SearchProductBloc extends Cubit<SearchProductBlocState> {
  final ProductRepository productRepository;
  SearchProductBloc({required this.productRepository})
    : super(
        SearchProductBlocState(
          error: null,
          errorMessage: null,
          products: null,
          searchQuery: '',
          stateStatus: StateStatus.initial,
        ),
      );

  Future<void> search({required String query}) async {
    if (query.trim().isEmpty) return;
    if (state.stateStatus == StateStatus.loading) return;
    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));
      final response = await productRepository.searchProduct(
        query: query.trim(),
      );
      emit(
        state.copyWith(
          products: response,
          stateStatus: response.isEmpty
              ? StateStatus.empty
              : StateStatus.success,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          error: e,
          errorMessage: e.toString(),
          searchQuery: query,
        ),
      );
    }
  }
}
