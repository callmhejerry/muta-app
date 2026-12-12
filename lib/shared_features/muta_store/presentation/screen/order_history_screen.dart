import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/custom_popup_menu.dart';
import 'package:muta_app/shared_features/muta_store/bloc/order_bloc/order_bloc.dart';
import 'package:muta_app/shared_features/muta_store/bloc/order_bloc/order_bloc_state.dart';
import 'package:muta_app/shared_features/muta_store/presentation/screen/view_products_in_order.dart';

import 'package:muta_app/shared_features/muta_store/presentation/widgets/order_item_card_widget.dart';
import 'package:muta_app/shared_features/muta_store/presentation/widgets/sort_products_popup_menu.dart';

class OrderHistoryScreen extends StatefulWidget {
  static const coachPath = 'coach/order-history';

  const OrderHistoryScreen({super.key});

  @override
  State<OrderHistoryScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<OrderHistoryScreen> {
  final popupMenuController = CustomPopupMenuController();
  late final OrderBloc orderBloc;

  @override
  void initState() {
    super.initState();
    orderBloc = context.read<OrderBloc>();
    orderBloc.getOrders();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrderBloc, OrderBlocState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: Text('Order History'),
            actions: [
              if (state.orderItems.isNotEmpty)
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
                      orderBloc.sortOrderByPrice(sortOrder: sortOrder);
                      popupMenuController.removeOverlay();
                    },
                    onSortOrderByRating: (sortOrder) {
                      orderBloc.sortOrderByRating(sortOrder: sortOrder);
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
                  if (state.orderItems.isNotEmpty)
                    SliverGrid.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisExtent: 304,
                        mainAxisSpacing: 20,
                      ),
                      itemCount: state.orderItems.length,
                      itemBuilder: (context, index) {
                        final orderItem = state.orderItems[index];
                        return OrderItemCardWidget(
                          orderItem: orderItem,
                          selectedProduct: orderItem.items.first,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return ViewProductsInOrder(
                                    orderEntity: orderItem,
                                  );
                                },
                              ),
                            );
                          },
                        );
                      },
                    )
                  else if (state.orderItems.isEmpty &&
                      state.stateStatus == StateStatus.loading)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: SpinKitFadingCircle(
                          size: 30,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    )
                  else if (state.stateStatus == StateStatus.empty)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(child: Text('No items')),
                    ),
                  if (state.orderItems.isEmpty &&
                      state.stateStatus == StateStatus.error)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Column(
                        mainAxisAlignment: .center,
                        children: [
                          Text(
                            state.errorMessage ?? "Opps something went wrong",
                          ),
                          FilledButton(
                            onPressed: () {
                              orderBloc.getOrders();
                            },
                            child: Text('Try again'),
                          ),
                        ],
                      ),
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
                    SliverGap(20),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
