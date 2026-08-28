import 'package:flutter/material.dart';
import 'package:muta_app/router/router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/utils/int_extention.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/custom_popup_menu.dart';
import 'package:muta_app/user_app/features/muta_store/bloc/cart_bloc/cart_bloc.dart';
import 'package:muta_app/user_app/features/muta_store/bloc/cart_bloc/cart_bloc_event.dart';
import 'package:muta_app/user_app/features/muta_store/bloc/cart_bloc/cart_bloc_state.dart';
import 'package:muta_app/user_app/features/muta_store/bloc/current_order_price_bloc/current_order_price_bloc.dart';
import 'package:muta_app/user_app/features/muta_store/presentation/widgets/muta_store_item_card_widget.dart';
import 'package:muta_app/user_app/features/muta_store/presentation/widgets/sort_products_popup_menu.dart';

import '../../bloc/current_order_price_bloc/current_order_price_state.dart';
import '../routes/muta_store_routes.dart';

class CartScreen extends StatefulWidget {
  static const coachPath = 'coach/cart';

  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final popupMenuController = CustomPopupMenuController();
  late final CartBloc cartBloc;

  @override
  void initState() {
    super.initState();
    cartBloc = context.read<CartBloc>();
    cartBloc.add(LoadCart());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartBloc, CartState>(
      builder: (context, state) {
        return Scaffold(
          bottomNavigationBar: state.items.isEmpty
              ? null
              : Padding(
                  padding: EdgeInsetsGeometry.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  child: SafeArea(
                    top: false,
                    child:
                        BlocConsumer<
                          CurrentOrderPriceBloc,
                          CurrentOrderPriceState
                        >(
                          listenWhen: (previous, current) =>
                              previous.stateStatus != current.stateStatus,
                          listener: (context, currentOrderstate) {
                            if (currentOrderstate.currentOrderPrice != null &&
                                currentOrderstate.stateStatus == .success) {
                              if (AppConfig.userType == UserType.coach) {
                                CoachSelectPaymentRoute(
                                  deliveryFee: currentOrderstate
                                      .currentOrderPrice!
                                      .deliveryFee,
                                  totalItems: state.totalItems,
                                  amount: currentOrderstate
                                      .currentOrderPrice!
                                      .totalAmount,
                                ).push(context);
                              } else {
                                SelectPaymentRoute(
                                  deliveryFee: currentOrderstate
                                      .currentOrderPrice!
                                      .deliveryFee,
                                  totalItems: state.totalItems,
                                  amount: currentOrderstate
                                      .currentOrderPrice!
                                      .totalAmount,
                                ).push(context);
                              }
                            }
                          },
                          builder: (context, currentPriceState) {
                            return AppPrimaryButton(
                              showLoading:
                                  currentPriceState.stateStatus == .loading,
                              child: Text(
                                'Checkout (${NumberFormat.currency(locale: 'en_NG', symbol: '₦').format(state.totalAmount)})',
                                style: AppText.buttonText.copyWith(
                                  fontFamilyFallback: ['Inter'],
                                ),
                              ),
                              onTap: () {
                                context
                                    .read<CurrentOrderPriceBloc>()
                                    .getCurrentOrderPrice();
                              },
                            );
                          },
                        ),
                  ),
                ),
          appBar: AppBar(
            title: Text('Cart'),
            actions: [
              if (state.items.isNotEmpty)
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
                      cartBloc.add(
                        CartBlocEventSortCartItemsByPrice(sortOrder: sortOrder),
                      );
                      popupMenuController.removeOverlay();
                    },
                    onSortOrderByRating: (sortOrder) {
                      cartBloc.add(
                        CartBlocEventSortCartItemByRating(sortOrder: sortOrder),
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
              child: CustomScrollView(
                slivers: [
                  if (state.items.isEmpty)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(child: Text("No item in cart")),
                    ),
                  SliverGrid.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisExtent: 304,
                      mainAxisSpacing: 20,
                    ),
                    itemCount: state.items.length,
                    itemBuilder: (context, index) {
                      final product = state.items[index].product;
                      final cartItem = state.items[index];
                      return MutaStoreItemCardWidget(
                        productEntity: product,
                        cartItemEntity: cartItem,
                        price: cartItem.variantEntity.price.formatToNaira(),
                      );
                    },
                  ),
                  if (state.hasMore) ...[
                    SliverGap(30),
                    SliverToBoxAdapter(
                      child: Center(
                        child: AppSecondaryButton(
                          height: 41,
                          width: 102,
                          onTap: () {},
                          child: Text(
                            'Load more',
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.primaryColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],

                  SliverGap(20),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
