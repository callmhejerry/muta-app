import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/widgets/custom_popup_menu.dart';
import 'package:muta_app/features/muta_store/bloc/favorite_product_bloc/favorite_product_bloc.dart';
import 'package:muta_app/features/muta_store/bloc/favorite_product_bloc/favorite_product_bloc_event.dart';
import 'package:muta_app/features/muta_store/bloc/favorite_product_bloc/favortite_product_bloc_state.dart';
import 'package:muta_app/features/muta_store/presentation/widgets/muta_store_item_card_widget.dart';
import 'package:muta_app/features/muta_store/presentation/widgets/sort_products_popup_menu.dart';
import 'package:shimmer/shimmer.dart';

class FavoriteProductScreen extends StatefulWidget {
  static const name = 'favorite-product';
  static const path = 'favorite-product';

  static const coachName = 'coach-favorite-product';
  static const coachPath = 'coach/favorite-product';

  const FavoriteProductScreen({super.key});

  @override
  State<FavoriteProductScreen> createState() => _FavoriteProductScreenState();
}

class _FavoriteProductScreenState extends State<FavoriteProductScreen> {
  late final FavoriteProductBloc favoriteProductBloc;
  final popupMenuController = CustomPopupMenuController();

  @override
  void initState() {
    super.initState();
    favoriteProductBloc = context.read<FavoriteProductBloc>();
    if (favoriteProductBloc.state.stateStatus == StateStatus.initial) {
      favoriteProductBloc.add(FavoriteProductBlocEventGetFavoriteProducts());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoriteProductBloc, FavoriteProductBlocState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: Text('Favorites'),
            actions: [
              CustomPopupMenu(
                popupMenuController: popupMenuController,
                relativePosition: Offset(-150, 35), // Fixed position
                width: 176,
                height: 275,
                backgroundColor: Colors.white,
                borderRadius: 7,
                border: Border.all(color: Color(0xffD1D5DB)),
                boxShadow: [
                  BoxShadow(
                    offset: Offset(0, 4),
                    color: Colors.black.withValues(alpha: .16),
                    blurRadius: 4,
                  ),
                ],
                content: SortProductsPopupMenu(
                  onSortOrderByPrice: (sortOrder) {
                    favoriteProductBloc.add(
                      FavoriteProductBlocEventSortOrderByPrice(
                        sortOrder: sortOrder,
                      ),
                    );
                    popupMenuController.removeOverlay();
                  },
                  onSortOrderByRating: (sortOrder) {
                    favoriteProductBloc.add(
                      FavoriteProductBlocEventSortOrderByRating(
                        sortOrder: sortOrder,
                      ),
                    );
                    popupMenuController.removeOverlay();
                  },
                ),
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: SvgPicture.asset('assets/svgs/sort.svg'),
                ),
              ),
              Gap(20),
            ],
          ),
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: RefreshIndicator(
                onRefresh: () => favoriteProductBloc.refreshFavorites(),
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    if (state.favoriteProducts.isNotEmpty) ...[
                      SliverGrid.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisExtent: 304,
                          mainAxisSpacing: 20,
                        ),
                        itemCount: state.favoriteProducts.length,
                        itemBuilder: (context, index) {
                          final product = state.favoriteProducts[index];
                          return MutaStoreItemCardWidget(
                            productEntity: product,
                            cartItemEntity: null,
                            price: null,
                          );
                        },
                      ),
                    ],
                    if (state.stateStatus == StateStatus.loading &&
                        state.favoriteProducts.isEmpty)
                      SliverGrid.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisExtent: 304,
                          mainAxisSpacing: 20,
                        ),
                        itemCount: 6,
                        itemBuilder: (context, index) {
                          return Shimmer.fromColors(
                            baseColor: Colors.grey[300]!,
                            highlightColor: Colors.grey[100]!,
                            child: Container(
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(7),
                                border: Border.all(color: Color(0xffE5E7F3)),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(7),
                                      ),
                                    ),
                                  ),
                                  Gap(16),
                                  Container(
                                    height: 14,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  ),
                                  Gap(8),
                                  Container(
                                    height: 14,
                                    width: 90,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  ),
                                  Gap(16),
                                  Container(
                                    height: 41,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(7),
                                      border: Border.all(
                                        color: Color(0xffE5E7F3),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    if (state.stateStatus == StateStatus.empty ||
                        state.favoriteProducts.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: Center(
                          child: Text(
                            "No favorite products yet",
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    if (state.stateStatus == StateStatus.error)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                state.errorMessage ?? "something went wrong",
                                textAlign: TextAlign.center,
                              ),
                              FilledButton(
                                onPressed: () {
                                  favoriteProductBloc.add(
                                    FavoriteProductBlocEventGetFavoriteProducts(),
                                  );
                                },
                                child: Text("Try again"),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
