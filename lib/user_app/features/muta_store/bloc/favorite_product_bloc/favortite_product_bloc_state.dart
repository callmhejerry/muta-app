import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/user_app/features/muta_store/entities/product_entity.dart';

class FavoriteProductBlocState {
  final StateStatus stateStatus;
  final dynamic error;
  final String? errorMessage;
  List<ProductEntity> favoriteProducts;

  FavoriteProductBlocState({
    required this.error,
    required this.errorMessage,
    required this.favoriteProducts,
    required this.stateStatus,
  });

  FavoriteProductBlocState copyWith({
    String? errorMessage,
    StateStatus? stateStatus,
    dynamic error,
    List<ProductEntity>? favoriteProducts,
  }) {
    return FavoriteProductBlocState(
      error: error ?? this.error,
      errorMessage: errorMessage ?? this.errorMessage,
      favoriteProducts: favoriteProducts ?? this.favoriteProducts,
      stateStatus: stateStatus ?? this.stateStatus,
    );
  }
}
