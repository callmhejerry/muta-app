import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/app_text_field.dart';

class SelectPaymentScreen extends StatelessWidget {
  static const name = 'select-payment';
  static const path = 'select-payment';

  const SelectPaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Select Payment'),
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Color(0xffFCFCFC),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Color(0xffE5E7EB)),
                ),
                child: Column(
                  spacing: 18,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "ORDER SUMMARY",
                      style: AppText.smallText.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Divider(height: 0, color: Color(0xffE5E7EB)),
                    Row(
                      children: [
                        Text("Item's total (5)", style: AppText.bodyBase),
                        Gap(20),
                        Spacer(),
                        Text(
                          '#100,000',
                          style: AppText.smallText.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text("Delivery fees", style: AppText.bodyBase),
                        Gap(20),
                        Spacer(),
                        Text(
                          '#1,000',
                          style: AppText.smallText.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Divider(height: 0, color: Color(0xffE5E7EB)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 17,
                          ),
                        ),
                        Text(
                          '₦101,000',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 20,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Gap(16),
              Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Color(0xffFCFCFC),
                  border: Border.all(color: Color(0xffE5E7EB)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "1. ENTER YOUR DELIVERY ADDRESS",
                      style: AppText.smallText.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Gap(18),
                    AppTextField(hintText: "Full Name"),
                    Gap(14),
                    AppTextField(hintText: "Phone Number"),
                    Gap(14),
                    AppTextField(hintText: "Enter Delivery Address"),
                    Gap(14),
                    AppTextField(hintText: 'Delivery Note (Optional)'),
                  ],
                ),
              ),
              Gap(16),
              Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Color(0xffFCFCFC),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Color(0xffE5E7EB)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '2. CHOOSE PAYMENT METHOD',
                      style: AppText.smallText.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Gap(18),
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 24,
                        horizontal: 20,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xffF3F4F6),
                        border: Border.all(
                          color: Color(0xffE5E7EB),
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        spacing: 13,
                        children: [
                          Image.asset(
                            'assets/images/paystack.png',
                            height: 22,
                            width: 22,
                            fit: BoxFit.cover,
                          ),
                          Text('Paystack', style: AppText.bodyBase),
                        ],
                      ),
                    ),
                    Gap(14),
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 24,
                        horizontal: 20,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xffF3F4F6),
                        border: Border.all(
                          color: Color(0xffE5E7EB),
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        spacing: 13,
                        children: [
                          Image.asset(
                            'assets/images/pay-on-delivery.png',
                            height: 24,
                            width: 24,
                            fit: BoxFit.cover,
                          ),
                          Text('Pay on Delivery', style: AppText.bodyBase),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Gap(30),
              AppPrimaryButton(
                child: Text('Place Order', style: AppText.buttonText),
                onTap: () {},
              ),
              Gap(20),
            ],
          ),
        ),
      ),
    );
  }
}
