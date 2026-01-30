import 'package:go_router/go_router.dart';
import 'package:muta_app/features/muta_store/entities/product_entity.dart';
import 'package:muta_app/features/muta_store/presentation/screen/product_screen.dart';

abstract class MutaStoreRoutes {
  static final routes = [
    GoRoute(
      path: ProductScreen.path,
      name: ProductScreen.name,
      builder: (context, state) {
        final product = state.extra as Map<String, dynamic>;
        return ProductScreen(product: ProductEntity.fromJson(product));
      },
    ),
  ];
}
