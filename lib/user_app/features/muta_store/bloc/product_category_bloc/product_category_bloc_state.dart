import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/user_app/features/muta_store/entities/product_entity.dart';

class ProductCategoryBlocState {
  final List<ProductEntity> products;
  final StateStatus stateStatus;
  final String? errorMessage;
  ProductCategoryBlocState({
    required this.products,
    required this.stateStatus,
    this.errorMessage,
  });

  ProductCategoryBlocState copyWith({
    List<ProductEntity>? products,
    StateStatus? stateStatus,
    String? errorMessage,
  }) {
    return ProductCategoryBlocState(
      products: products ?? this.products,
      stateStatus: stateStatus ?? this.stateStatus,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
