import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/user_app/features/muta_store/entities/product_category_entity.dart';
import 'package:muta_app/user_app/features/muta_store/entities/product_entity.dart';

sealed class MutaStoreBlocState {}

class MutaStoreInitialState extends MutaStoreBlocState {}

class MutaStoreLoadedState extends MutaStoreBlocState {
  final List<ProductEntity> products;
  final List<ProductCategoryEntity> categories;
  final StateStatus state;
  final bool hasMore;

  MutaStoreLoadedState({
    required this.categories,
    required this.products,
    required this.state,
    required this.hasMore,
  });
}

class MutaStoreLoadingState extends MutaStoreBlocState {}

class MutaStoreErrorState extends MutaStoreBlocState {
  final dynamic error;
  final String errorMessage;

  MutaStoreErrorState({required this.error, required this.errorMessage});
}
