import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/user_app/features/muta_store/entities/product_entity.dart';

class SearchProductBlocState {
  final StateStatus stateStatus;
  final List<ProductEntity>? products;
  final String? errorMessage;
  final dynamic error;
  final String searchQuery;

  SearchProductBlocState({
    required this.error,
    required this.errorMessage,
    required this.products,
    required this.stateStatus,
    required this.searchQuery,
  });

  SearchProductBlocState copyWith({
    String? errorMessage,
    StateStatus? stateStatus,
    List<ProductEntity>? products,
    String? searchQuery,
    dynamic error,
  }) {
    return SearchProductBlocState(
      error: error ?? this.error,
      searchQuery: searchQuery ?? this.searchQuery,
      errorMessage: errorMessage ?? this.errorMessage,
      products: products ?? this.products,
      stateStatus: stateStatus ?? this.stateStatus,
    );
  }
}
