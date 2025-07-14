import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/search_input_decoration.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/muta_store/bloc/muta_store_bloc/muta_store_bloc.dart';
import 'package:muta_app/features/muta_store/bloc/muta_store_bloc/muta_store_bloc_state.dart';
import 'package:muta_app/features/muta_store/presentation/screen/cart_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/favorite_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/order_history_screen.dart';
import 'package:muta_app/features/muta_store/presentation/widgets/muta_store_item_card_widget.dart';

class MutaStoreScreen extends StatefulWidget {
  static const name = 'muta-store';
  static const path = '/muta-store';
  const MutaStoreScreen({super.key});

  @override
  State<MutaStoreScreen> createState() => _MutaStoreScreenState();
}

class _MutaStoreScreenState extends State<MutaStoreScreen> {
  late final MutaStoreBloc mutaStoreBloc;

  @override
  void initState() {
    super.initState();
    mutaStoreBloc = context.read<MutaStoreBloc>();
    mutaStoreBloc.getProductsAndCategories();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Muta Store'),
        actions: [
          InkWell(
            onTap: () {
              context.pushNamed(FavoriteProductScreen.name);
            },
            child: Badge(
              backgroundColor: Colors.deepOrange,
              label: Text('3'),
              offset: Offset(3, 11),
              textStyle: TextStyle(
                color: Colors.white,
                fontSize: 8,
                fontWeight: FontWeight.w600,
              ),
              child: Icon(Icons.favorite_outline),
            ),
          ),
          Gap(20),
          InkWell(
            onTap: () {
              context.pushNamed(CartScreen.name);
            },
            child: Badge(
              backgroundColor: Colors.deepOrange,
              label: Text('3'),
              offset: Offset(3, 11),
              textStyle: TextStyle(
                color: Colors.white,
                fontSize: 8,
                fontWeight: FontWeight.w600,
              ),
              child: Icon(Icons.shopping_cart_outlined),
            ),
          ),
          Gap(20),
          InkWell(
            onTap: () {
              context.pushNamed(OrderHistoryScreen.name);
            },
            child: Badge(
              backgroundColor: Colors.deepOrange,
              label: Text('3'),
              offset: Offset(5, 8),
              textStyle: TextStyle(
                color: Colors.white,
                fontSize: 8,
                fontWeight: FontWeight.w600,
              ),
              child: SvgPicture.asset('assets/svgs/order.svg'),
            ),
          ),
          Gap(20),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
        child: BlocBuilder<MutaStoreBloc, MutaStoreBlocState>(
          builder: (context, state) {
            return CustomScrollView(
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
                    decoration: searchInputDecoration(
                      hintText: 'Search workout plans',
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
                          /// todo: fetch products by categories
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
                            child: Text(category, style: AppText.tinyText),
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
                    itemCount: state.products.length,
                    itemBuilder: (context, index) {
                      final product = state.products[index];
                      return MutaStoreItemCardWidget(productEntity: product);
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
              ],
            );
          },
        ),
      ),
    );
  }
}
