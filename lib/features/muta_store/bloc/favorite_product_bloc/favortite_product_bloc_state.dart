import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/features/muta_store/entities/product_entity.dart';

class FavortiteProductBlocState {
  final StateStatus stateStatus;
  final dynamic error;
  final String? errorMessage;
  List<ProductEntity> favoriteProducts;

  FavortiteProductBlocState({
    required this.error,
    required this.errorMessage,
    required this.favoriteProducts,
    required this.stateStatus,
  });

  FavortiteProductBlocState copyWith({
    String? errorMessage,
    StateStatus? stateStatus,
    dynamic error,
    List<ProductEntity>? favoriteProducts,
  }) {
    return FavortiteProductBlocState(
      error: error ?? this.error,
      errorMessage: errorMessage ?? this.errorMessage,
      favoriteProducts: favoriteProducts ?? this.favoriteProducts,
      stateStatus: stateStatus ?? this.stateStatus,
    );
  }
}
