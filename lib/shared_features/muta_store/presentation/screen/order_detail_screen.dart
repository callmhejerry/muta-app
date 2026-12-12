import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/utils/int_extention.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/shared_features/muta_store/bloc/order_bloc/order_bloc.dart';
import 'package:muta_app/shared_features/muta_store/presentation/routes/coach_muta_store_route.dart';
import 'package:muta_app/shared_features/muta_store/presentation/widgets/cancel_order_dialog.dart';
import 'package:provider/provider.dart';

import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/widgets/rate_bottom_sheet.dart';
import 'package:muta_app/locator.dart';
import 'package:muta_app/shared_features/muta_store/data/respository/orders_repository.dart';
import 'package:muta_app/shared_features/muta_store/presentation/widgets/thank_you_for_rating_bottom_sheet.dart';

import '../../entities/order_entity.dart';
import '../../entities/order_status.dart';
import '../routes/muta_store_routes.dart';

class OrderDetailScreen extends StatelessWidget {
  final OrderEntity orderEntity;
  const OrderDetailScreen({super.key, required this.orderEntity});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Order Detail'),
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.close),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              Gap(16),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 24),
                decoration: BoxDecoration(
                  color: Color(0xffFAFAFA),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.symmetric(
                    horizontal: BorderSide(width: 4, color: Color(0xffC2C2C2)),
                  ),
                ),
                child: Column(
                  children: [
                    Gap(28),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Date ordered',
                          style: AppText.smallText.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          // '13 May 2024',
                          DateFormat(
                            'dd MMM yyyy',
                          ).format(orderEntity.dateOrdered),
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xff262626),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    Divider(height: 40, color: Color(0xffD9D9D9)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Product',
                          style: AppText.smallText.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          orderEntity.items[0].productEntity.name,
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xff262626),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    Divider(height: 40, color: Color(0xffD9D9D9)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Quantity',
                          style: AppText.smallText.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          orderEntity.quantity.toString(),
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xff262626),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    Divider(height: 40, color: Color(0xffD9D9D9)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Order Status',
                          style: AppText.smallText.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Row(children: [Text(orderEntity.status.label)]),
                      ],
                    ),
                    Divider(height: 40, color: Color(0xffD9D9D9)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Item Total',
                          style: AppText.smallText.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          (orderEntity.totalAmount - orderEntity.deliveryFee)
                              .formatToNaira(),
                          style: TextStyle(
                            fontFamilyFallback: [
                              'Inter',
                              'Roboto',
                              'AlbertSans',
                            ],
                            fontSize: 14,
                            color: Color(0xff262626),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    Divider(height: 40, color: Color(0xffD9D9D9)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Delivery Fee',
                          style: AppText.smallText.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          (orderEntity.deliveryFee).formatToNaira(),
                          style: TextStyle(
                            fontFamilyFallback: ['Inter'],
                            fontSize: 14,
                            color: Color(0xff262626),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    Divider(height: 40, color: Color(0xffD9D9D9)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Delivery Method',
                          style: AppText.smallText.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          orderEntity.paymentMethod,
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xff262626),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    Divider(height: 40, color: Color(0xffD9D9D9)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total',
                          style: AppText.smallText.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          (orderEntity.totalAmount).formatToNaira(),
                          style: AppText.smallText.copyWith(
                            fontFamilyFallback: [
                              'Inter',
                              'Roboto',
                              'AlbertSans',
                            ],
                            fontWeight: FontWeight.bold,
                            color: Color(0xff262626),
                          ),
                        ),
                      ],
                    ),
                    Divider(height: 40, color: Color(0xffD9D9D9)),
                    Gap(40),
                  ],
                ),
              ),

              Gap(22),
              if (orderEntity.paymentStatus == 'pending' &&
                  orderEntity.status == .pending) ...[
                AppPrimaryButton(
                  child: Text("Make payment", style: AppText.buttonText),
                  onTap: () {
                    if (AppConfig.userType == UserType.coach) {
                      CoachSelectPaymentRoute(
                        orderId: orderEntity.id,
                        deliveryFee: orderEntity.deliveryFee,
                        totalItems: orderEntity.quantity,
                        amount: orderEntity.totalAmount,
                      ).push(context);
                    } else {
                      SelectPaymentRoute(
                        orderId: orderEntity.id,
                        deliveryFee: orderEntity.deliveryFee,
                        totalItems: orderEntity.quantity,
                        amount: orderEntity.totalAmount,
                      ).push(context);
                    }
                  },
                ),
                Gap(22),
              ],

              // #23: customers rate delivered orders; admins see it on the
              // admin Reviews page
              if (orderEntity.status == OrderStatus.delivered) ...[
                _RateOrderButton(order: orderEntity),
                Gap(17),
              ],

              if (orderEntity.status.canCancel)
                AppSecondaryButton(
                  onTap: () {
                    final orderBloc = context.read<OrderBloc>();
                    // This page is pushed with Navigator (not go_router), and
                    // go_router's context.pop() here could throw before the
                    // cancel request was sent. Use the plain Navigator.
                    final pageNavigator = Navigator.of(context);
                    showDialog(
                      context: context,
                      builder: (dialogContext) {
                        return CancelOrderDialog(
                          no: () => Navigator.of(dialogContext).pop(),
                          yes: () async {
                            Navigator.of(dialogContext).pop();
                            final cancelled = await orderBloc.cancelOrder(
                              orderId: orderEntity.id,
                            );
                            // leave the details page so the refreshed list
                            // shows the cancelled status
                            if (cancelled && pageNavigator.mounted) {
                              pageNavigator.maybePop();
                            }
                          },
                        );
                      },
                    );
                  },
                  color: Color(0xffFF5252),
                  child: Text(
                    "Cancel Order",
                    style: AppText.secButtonText.copyWith(
                      color: Color(0xffFF5252),
                    ),
                  ),
                ),

              if (orderEntity.status.canCancel) Gap(17),
            ],
          ),
        ),
      ),
    );
  }
}

class _RateOrderButton extends StatefulWidget {
  final OrderEntity order;
  const _RateOrderButton({required this.order});

  @override
  State<_RateOrderButton> createState() => _RateOrderButtonState();
}

class _RateOrderButtonState extends State<_RateOrderButton> {
  late int? _rating = widget.order.myRating;

  Future<void> _rate() async {
    await showModalBottomSheet(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.60,
      ),
      builder: (sheetContext) {
        return RateBottomSheet(
          type: "order",
          onSubmit: ({required double rating, String? review}) async {
            await sl<OrdersRepository>().rateOrder(
              orderId: widget.order.id,
              rating: rating.round().clamp(1, 5),
              comment: review,
            );
            if (mounted) setState(() => _rating = rating.round().clamp(1, 5));
            if (sheetContext.mounted) Navigator.of(sheetContext).pop();
            if (mounted) {
              context.read<OrderBloc>().getOrders(showError: false);
              showModalBottomSheet(
                context: context,
                builder: (_) => ThankYouForRatingBottomSheet(),
              );
            }
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final rated = _rating != null;
    return AppSecondaryButton(
      onTap: _rate,
      color: AppColors.accent,
      child: Text(
        rated
            ? "You rated this order ${"★" * _rating!} · Change"
            : "Rate this order",
        style: AppText.secButtonText.copyWith(color: AppColors.accent),
      ),
    );
  }
}
