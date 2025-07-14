import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/muta_store/entities/order_item_entity.dart';
import 'package:muta_app/features/muta_store/entities/order_status.dart';
import 'package:muta_app/features/muta_store/entities/product_entity.dart';
import 'package:muta_app/features/muta_store/presentation/screen/order_detail_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/product_screen.dart';

class OrderItemCardWidget extends StatelessWidget {
  final OrderItemEntity orderItem;
  const OrderItemCardWidget({super.key, required this.orderItem});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Container(
        height: 304,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xffE5E7EB)),
          borderRadius: BorderRadius.circular(7),
          color: Color(0xffFCFCFC),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (orderItem.productEntity.productImage == null)
                    Image.asset(
                      'assets/images/shoe.jpg',
                      height: 115,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    )
                  else
                    CachedNetworkImage(
                      imageUrl: orderItem.productEntity.productImage!,
                      height: 115,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorWidget:
                          (context, url, error) => Image.asset(
                            'assets/images/shoe.jpg',
                            height: 115,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                    ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: 15,
                        right: 15,
                        top: 15,
                        bottom: 13,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "${orderItem.productEntity.name} (3)",
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.smallText.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Gap(8),
                          FittedBox(
                            child: Text(
                              DateFormat(
                                "d-MMM-yyyy, h:mma",
                              ).format(orderItem.date),
                              style: AppText.tinyText.copyWith(
                                color: AppColors.neutrals,
                              ),
                            ),
                          ),
                          Gap(8),
                          Row(
                            spacing: 5,
                            children: [
                              Text(
                                "Status: ${orderItem.status.name}",
                                style: AppText.tinyText.copyWith(
                                  color: AppColors.neutrals,
                                ),
                              ),
                              Container(
                                width: 9,
                                height: 9,
                                decoration: BoxDecoration(
                                  color: orderItem.status.toColor(),
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              InkWell(
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) {
                                        return OrderDetailScreen();
                                      },
                                    ),
                                  );
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Text(
                                    'View order',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.primaryColor,
                                    ),
                                  ),
                                ),
                              ),

                              Icon(
                                Icons.star_border,
                                color: AppColors.neutrals,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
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
