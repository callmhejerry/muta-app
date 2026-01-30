import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/utils/int_extention.dart';
import 'package:muta_app/core/utils/search_input_decoration.dart';
import 'package:muta_app/features/muta_store/bloc/search_product_bloc/search_product_bloc.dart';
import 'package:muta_app/features/muta_store/bloc/search_product_bloc/search_product_bloc_state.dart';
import 'package:muta_app/features/muta_store/presentation/widgets/muta_store_item_card_widget.dart';

class SearchProductScreen extends StatefulWidget {
  static const name = "search-product-screen";
  static const path = "search-product";

  static const coachName = "coach-search-product-screen";
  static const coachPath = "coach/search-product";

  const SearchProductScreen({super.key});

  @override
  State<SearchProductScreen> createState() => _SearchProductScreenState();
}

class _SearchProductScreenState extends State<SearchProductScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Search Product")),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              autofocus: true,
              onSubmitted: (value) {
                context.read<SearchProductBloc>().search(
                  query: _searchController.text,
                );
              },
              decoration: searchInputDecoration(
                hintText: 'Search products',
                suffixIcon: ListenableBuilder(
                  listenable: _searchController,
                  builder: (context, _) {
                    return Visibility(
                      visible: _searchController.text.trim().isNotEmpty,
                      child: IconButton(
                        onPressed: () {
                          _searchController.clear();
                        },
                        icon: Icon(Icons.clear),
                      ),
                    );
                  },
                ),
              ),
            ),
            Gap(20),
            Expanded(
              child: BlocBuilder<SearchProductBloc, SearchProductBlocState>(
                builder: (context, state) {
                  if (state.stateStatus == StateStatus.loading) {
                    return Center(
                      child: SpinKitFadingCircle(
                        color: AppColors.primaryColor,
                        size: 24,
                      ),
                    );
                  }
                  if (state.products != null && state.products!.isEmpty) {
                    return Center(child: Text("No products found"));
                  }

                  if (state.products != null) {
                    return GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisExtent: 304,
                        mainAxisSpacing: 20,
                      ),
                      itemCount: state.products!.length,
                      itemBuilder: (context, index) {
                        final product = state.products![index];
                        return MutaStoreItemCardWidget(
                          productEntity: product,
                          cartItemEntity: null,
                          price: product.price.formatToNaira(),
                        );
                      },
                    );
                  }

                  if (state.stateStatus == StateStatus.error) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            state.errorMessage ?? "Opps something went wrong",
                            textAlign: TextAlign.center,
                          ),
                          FilledButton(
                            onPressed: () {
                              context.read<SearchProductBloc>().search(
                                query: state.searchQuery,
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
                  }

                  return SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
