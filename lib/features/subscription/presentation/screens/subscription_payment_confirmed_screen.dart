import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/home/blocs/user_bottom_navigation_bloc/user_bottom_navigation_bloc.dart';
import 'package:muta_app/features/subscription/bloc/manage_subcription_bloc/manage_subcription_bloc.dart';
import 'package:muta_app/features/subscription/presentation/screens/manage_subscription_screen.dart';
import 'package:muta_app/features/subscription/presentation/screens/view_redeem_code_screen.dart';
import 'package:provider/provider.dart';

class SubscriptionPaymentConfirmedScreen extends StatelessWidget {
  static const name = "subscription-payment-confirmed-screen";
  static const path = "subscription-payment-confirmed";
  final String amount;
  final String duration;
  final bool isGift;
  final String? recipientEmail;
  final String? paystackReference;
  const SubscriptionPaymentConfirmedScreen({
    super.key,
    required this.amount,
    required this.duration,
    required this.isGift,
    required this.recipientEmail,
    required this.paystackReference,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Paystack")),
      body: SafeArea(
        child: SingleChildScrollView(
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
                                text: "NGN $amount ",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.tertiaryColor,
                                  fontSize: 13,
                                ),
                              ),
                              TextSpan(
                                text: duration,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xff4D4D4D),
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Divider(height: 18 * 2, color: Color(0xffD9D9D9)),
                    Text(
                      'Payment Confirmed',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xff00C49A),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Gap(23),
                    SvgPicture.asset('assets/svgs/big_check.svg'),
                    Gap(28),
                    Text(
                      isGift
                          ? "You have successfully gifted $recipientEmail a premium subscription"
                          : 'Your account will be activated as premium shortly.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Gap(60),
                    // Divider(height: 18 * 2, color: Color(0xffD9D9D9)),
                    // Text(
                    //   "demo@paystack.com",
                    //   style: TextStyle(fontSize: 13, color: Color(0xff4D4D4D)),
                    // ),
                    // Gap(25),
                  ],
                ),
              ),

              Gap(23),
              AppPremiumButton(
                onTap: () {
                  if (isGift) {
                    if (paystackReference != null) {
                      context.pushNamed(
                        ViewRedeemCodeScreen.name,
                        queryParameters: {
                          'paystackReferenceCode': paystackReference,
                        },
                      );
                      return;
                    }
                    context.read<UserBottomNavigationBloc>().onTap(
                      context: context,
                      index: 0,
                    );
                    return;
                  }
                  context.read<ManageSubcriptionBloc>().getSubscriptionStatus();
                  context.pushNamed(ManageSubscriptionScreen.name);
                },
                child: Text("Continue", style: AppText.buttonText),
              ),
              Gap(10),
            ],
          ),
        ),
      ),
    );
  }
}
