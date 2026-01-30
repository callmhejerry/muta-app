import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/muta_store/bloc/order_bloc/order_bloc.dart';
import 'package:muta_app/features/muta_store/presentation/screen/muta_store_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/order_history_screen.dart';
import 'package:muta_app/router/router.dart';

class PaymentConfirmedScreen extends StatelessWidget {
  static const name = "payment-confirmed-screen";
  static const path = "payment-confirmed";

  static const coachName = "coach-payment-confirmed-screen";
  static const coachPath = "coach/payment-confirmed";

  final String amount;
  const PaymentConfirmedScreen({super.key, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Paystack")),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            Gap(16),
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 22),
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    offset: Offset(0, 0),
                    blurRadius: 16,
                    color: Color(0xffAAAAAA).withValues(alpha: .11),
                  ),
                ],
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Gap(15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset(
                        "assets/logo/paystack_logo.png",
                        height: 17,
                        width: 91,
                        fit: BoxFit.cover,
                      ),
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: "Pay ",
                              style: TextStyle(
                                color: Color(0xff4D4D4D),
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            TextSpan(
                              text: "NGN $amount",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.tertiaryColor,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Divider(height: 18 * 2, color: Color(0xffD9D9D9)),
                  Text('Payment Status', style: TextStyle(fontSize: 16)),
                  Gap(23),
                  SvgPicture.asset('assets/svgs/big_check.svg'),
                  Gap(28),
                  Text(
                    'Payment confirmed',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff00C49A),
                    ),
                  ),
                  Gap(60),
                  Divider(height: 18 * 2, color: Color(0xffD9D9D9)),
                  Text(
                    "demo@paystack.com",
                    style: TextStyle(fontSize: 13, color: Color(0xff4D4D4D)),
                  ),
                  Gap(25),
                ],
              ),
            ),
            Gap(46),
            AppPrimaryButton(
              onTap: () {
                context.read<OrderBloc>().getOrders();
                switch (AppConfig.userType) {
                  case .coach:
                    context.replaceNamed(OrderHistoryScreen.coachName);
                    break;
                  default:
                    context.replaceNamed(OrderHistoryScreen.name);
                }
              },
              child: Text("View Order", style: AppText.buttonText),
            ),
            Gap(23),
            AppSecondaryButton(
              onTap: () {
                context.goNamed(MutaStoreScreen.name);
              },
              child: Text("Back to store", style: AppText.secButtonText),
            ),
          ],
        ),
      ),
    );
  }
}
