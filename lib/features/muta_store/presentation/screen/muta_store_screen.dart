import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/utils/int_extention.dart';
import 'package:muta_app/core/utils/search_input_decoration.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/muta_store/bloc/cart_bloc/cart_bloc.dart';
import 'package:muta_app/features/muta_store/bloc/cart_bloc/cart_bloc_event.dart';
import 'package:muta_app/features/muta_store/bloc/favorite_product_bloc/favorite_product_bloc.dart';
import 'package:muta_app/features/muta_store/bloc/favorite_product_bloc/favorite_product_bloc_event.dart';
import 'package:muta_app/features/muta_store/bloc/muta_store_bloc/muta_store_bloc.dart';
import 'package:muta_app/features/muta_store/bloc/muta_store_bloc/muta_store_bloc_state.dart';
import 'package:muta_app/features/muta_store/bloc/order_bloc/order_bloc.dart';
import 'package:muta_app/features/muta_store/presentation/screen/product_categories_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/search_product_screen.dart';
import 'package:muta_app/features/muta_store/presentation/widgets/cart_items_badge.dart';
import 'package:muta_app/features/muta_store/presentation/widgets/favorite_product_badge.dart';
import 'package:muta_app/features/muta_store/presentation/widgets/muta_store_item_card_widget.dart';
import 'package:muta_app/features/muta_store/presentation/widgets/order_items_badge.dart';
import 'package:shimmer/shimmer.dart';

class MutaStoreScreen extends StatefulWidget {
  static const name = 'muta-store';
  static const path = '/muta-store';
  static const coachPath = '/coach/muta-store';
  static const coachName = 'coach-muta-store';

  const MutaStoreScreen({super.key});

  @override
  State<MutaStoreScreen> createState() => _MutaStoreScreenState();
}

class _MutaStoreScreenState extends State<MutaStoreScreen> {
  late final MutaStoreBloc mutaStoreBloc;
  late final FavoriteProductBloc favoriteProductBloc;
  late final CartBloc cartBloc;
  late final OrderBloc orderBloc;

  @override
  void initState() {
    super.initState();
    mutaStoreBloc = context.read<MutaStoreBloc>();
    cartBloc = context.read<CartBloc>();
    orderBloc = context.read<OrderBloc>();

    cartBloc.add(LoadCart());
    orderBloc.getOrders();
    favoriteProductBloc = context.read<FavoriteProductBloc>();
    mutaStoreBloc.getProductsAndCategories();
    favoriteProductBloc.add(FavoriteProductBlocEventGetFavoriteProducts());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Muta Store'),
        actions: [
          FavoriteProductBadge(),
          Gap(20),
          CartItemsBadge(),
          Gap(20),
          OrderItemsBadge(),
          Gap(20),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
        child: BlocBuilder<MutaStoreBloc, MutaStoreBlocState>(
          builder: (context, state) {
            return RefreshIndicator(
              onRefresh: () => mutaStoreBloc.refreshStore(),
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(7),
                      child: SizedBox(
                        height: 117,
                        width: double.infinity,
                        child: Stack(
                          children: [
                            Image.asset(
                              'assets/images/store-image.jpg',
                              width: double.infinity,
                              height: 117,
                              fit: BoxFit.cover,
                            ),
                            Positioned.fill(
                              child: ColoredBox(
                                color: Color(0xff00397B).withValues(alpha: .8),
                              ),
                            ),
                            Positioned.fill(
                              child: Center(
                                child: Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 35),
                                  child: Text(
                                    'Shop premium gear to support your fitness journey.',
                                    textAlign: TextAlign.center,
                                    style: AppText.bodyBase.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SliverGap(24),
                  SliverToBoxAdapter(
                    child: TextField(
                      canRequestFocus: false,
                      onTap: () {
                        context.pushNamed(SearchProductScreen.name);
                      },
                      decoration: searchInputDecoration(
                        hintText: 'Search products',
                      ),
                    ),
                  ),
                  SliverGap(24),
                  if (state is MutaStoreLoadedState) ...[
                    SliverToBoxAdapter(
                      child: Text(
                        'Categories',
                        style: AppText.smallText.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SliverGap(8),
                    SliverGrid.builder(
                      itemCount: (state).categories.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisExtent: 39,
                        mainAxisSpacing: 13,
                      ),
                      itemBuilder: (context, index) {
                        final category = state.categories[index];
                        return InkWell(
                          onTap: () {
                            context.pushNamed(
                              switch (AppConfig.userType) {
                                .coach => ProductCategoriesScreen.coachName,
                                _ => ProductCategoriesScreen.name,
                              },
                              queryParameters: {
                                'categoryId': category.id,
                                'categoryName': category.title,
                              },
                            );
                          },
                          child: Container(
                            height: 39,
                            decoration: BoxDecoration(
                              color: Color(0xffE5E7F3),
                              borderRadius: BorderRadius.circular(7),
                              border: Border.all(color: Color(0xffD1D5DB)),
                            ),
                            alignment: Alignment.center,
                            padding: EdgeInsets.symmetric(vertical: 11),
                            child: FittedBox(
                              child: Text(
                                category.title,
                                style: AppText.tinyText,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    SliverGap(24),
                    SliverToBoxAdapter(
                      child: Row(
                        children: [
                          Text(
                            'All Items',
                            style: AppText.smallText.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Spacer(),
                          Gap(23),
                          SvgPicture.asset('assets/svgs/sort.svg'),
                        ],
                      ),
                    ),
                    SliverGap(8),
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
                    if (state.hasMore) ...[
                      SliverGap(30),
                      SliverToBoxAdapter(
                        child: Center(
                          child: switch (state.state) {
                            StateStatus.loading => SpinKitFadingCircle(
                              color: AppColors.primaryColor,
                              size: 24,
                            ),
                            _ => AppSecondaryButton(
                              height: 41,
                              width: 102,
                              onTap: () {
                                mutaStoreBloc.getMoreProducts();
                              },
                              child: Text(
                                'Load more',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: AppColors.primaryColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          },
                        ),
                      ),
                      SliverGap(20),
                    ],
                  ],
                  if (state is MutaStoreLoadingState) ...[
                    SliverToBoxAdapter(
                      child: Text(
                        'Categories',
                        style: AppText.smallText.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SliverGap(8),
                    SliverGrid.builder(
                      itemCount: 6,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisExtent: 39,
                        mainAxisSpacing: 13,
                      ),
                      itemBuilder: (context, index) {
                        return Shimmer.fromColors(
                          baseColor: Colors.grey[300]!,
                          highlightColor: Colors.grey[100]!,
                          child: Container(
                            height: 39,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(7),
                            ),
                          ),
                        );
                      },
                    ),
                    SliverGap(24),
                    SliverToBoxAdapter(
                      child: Row(
                        children: [
                          Text(
                            'All Items',
                            style: AppText.smallText.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Spacer(),
                          SvgPicture.asset('assets/svgs/filter.svg'),
                          Gap(23),
                          SvgPicture.asset('assets/svgs/sort.svg'),
                        ],
                      ),
                    ),
                    SliverGap(8),
                    SliverGrid.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisExtent: 304,
                        mainAxisSpacing: 20,
                      ),
                      itemCount: 4,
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
                    SliverGap(20),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
