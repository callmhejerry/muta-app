import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_text.dart';

import '../../../../../core/utils/int_extention.dart';

class CheckOutScreen extends StatelessWidget {
  const CheckOutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Checkout")),
      body: SingleChildScrollView(
        child: Column(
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
                      Text("Item's total (${7})", style: AppText.bodyBase),
                      Gap(20),
                      Spacer(),
                      Text(
                        10000.formatToNaira(),
                        style: AppText.smallText.copyWith(
                          fontWeight: FontWeight.w600,
                          fontFamilyFallback: ['Inter', 'Roboto', 'AlbertSans'],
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
                        (1000).formatToNaira(),
                        style: TextStyle(
                          fontFamilyFallback: ['Inter', 'Roboto', 'AlbertSans'],
                          fontWeight: FontWeight.w700,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
