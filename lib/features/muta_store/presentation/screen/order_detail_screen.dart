import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/app_text_field.dart';
import 'package:muta_app/features/muta_store/presentation/widgets/cancel_order_dialog.dart';
import 'package:muta_app/features/muta_store/presentation/widgets/rate_order_bottom_sheet.dart';

class OrderDetailScreen extends StatelessWidget {
  const OrderDetailScreen({super.key});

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
                          '13 May 2024',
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
                          'Nike Joyride Run FlyKnit',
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
                          '2',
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
                          'Status',
                          style: AppText.smallText.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Row(children: [Text('Pending')]),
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
                          '₦100,000',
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
                          'Delivery Fee',
                          style: AppText.smallText.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '₦1,000',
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
                          'Delivery Method',
                          style: AppText.smallText.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          'Pay on Delivery',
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
                          '₦101,000',
                          style: AppText.smallText.copyWith(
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
              AppPrimaryButton(
                child: Text("Rate Order", style: AppText.buttonText),
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    backgroundColor: Colors.white,
                    useSafeArea: true,
                    isDismissible: true,
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.sizeOf(context).height * .9,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(45),
                        topRight: Radius.circular(45),
                      ),
                    ),
                    builder: (context) {
                      return RateOrderBottomSheet();
                    },
                  );
                },
              ),
              Gap(22),
              // TODO only show this when the order is in pending
              AppSecondaryButton(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return CancelOrderDialog();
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

              Gap(17),
            ],
          ),
        ),
      ),
    );
  }
}
