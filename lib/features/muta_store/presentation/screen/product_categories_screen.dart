import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/utils/int_extention.dart';
import 'package:muta_app/features/muta_store/bloc/product_category_bloc/product_category_bloc.dart';
import 'package:muta_app/features/muta_store/bloc/product_category_bloc/product_category_bloc_state.dart';
import 'package:muta_app/features/muta_store/presentation/widgets/muta_store_item_card_widget.dart';

class ProductCategoriesScreen extends StatefulWidget {
  static const name = 'product-categories-screen';
  static const path = 'product-categories';

  static const coachName = 'coach-product-categories-screen';
  static const coachPath = 'coach/product-categories';

  final String categoryId;
  final String categoryName;

  const ProductCategoriesScreen({
    super.key,
    required this.categoryId,
    required this.categoryName,
  });

  @override
  State<ProductCategoriesScreen> createState() =>
      _ProductCategoriesScreenState();
}

class _ProductCategoriesScreenState extends State<ProductCategoriesScreen> {
  late final ProductCategoryBloc _productCategoryBloc;
  @override
  void initState() {
    super.initState();
    _productCategoryBloc = context.read<ProductCategoryBloc>();
    _productCategoryBloc.getProductsByCategory(categoryId: widget.categoryId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.categoryName)),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
        child: BlocBuilder<ProductCategoryBloc, ProductCategoryBlocState>(
          builder: (context, state) {
            if (state.stateStatus == StateStatus.loading) {
              return Center(
                child: SpinKitFadingCircle(
                  color: AppColors.primaryColor,
                  size: 24.0,
                ),
              );
            } else if (state.stateStatus == StateStatus.error) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Error: ${state.errorMessage}',
                      textAlign: TextAlign.center,
                    ),
                    FilledButton(
                      onPressed: () {
                        _productCategoryBloc.getProductsByCategory(
                          categoryId: widget.categoryId,
                        );
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                      ),
                      child: Text("Try again"),
                    ),
                  ],
                ),
              );
            } else if (state.stateStatus == StateStatus.success &&
                state.products.isEmpty) {
              return const Center(child: Text('No products found.'));
            }
            return CustomScrollView(
              slivers: [
                SliverGrid.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisExtent: 304,
                    mainAxisSpacing: 20,
                  ),
                  itemCount: state.products.length,
                  itemBuilder: (context, index) {
                    final product = state.products[index];
                    return MutaStoreItemCardWidget(
                      productEntity: product,
                      cartItemEntity: null,
                      price: product.price.formatToNaira(),
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
