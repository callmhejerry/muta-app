import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/rate_bottom_sheet.dart';
import 'package:muta_app/features/muta_store/entities/order_entity.dart';
import 'package:muta_app/features/muta_store/entities/order_status.dart';
import 'package:muta_app/features/muta_store/presentation/screen/order_detail_screen.dart';

class OrderItemCardWidget extends StatelessWidget {
  final OrderEntity orderItem;
  final OrderItemEntity selectedProduct;
  final VoidCallback onTap;
  final bool useRateOrder;
  const OrderItemCardWidget({
    super.key,
    required this.orderItem,
    required this.selectedProduct,
    this.useRateOrder = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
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
                  if (selectedProduct.productEntity.productImage == null)
                    Image.asset(
                      'assets/images/shoe.jpg',
                      height: 115,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    )
                  else
                    CachedNetworkImage(
                      imageUrl: selectedProduct.productEntity.productImage!,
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
                            "${selectedProduct.productEntity.name} (${selectedProduct.quantity})",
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
                              ).format(orderItem.dateOrdered),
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
                                  if (useRateOrder) {
                                    showModalBottomSheet(
                                      context: context,
                                      backgroundColor: Colors.white,
                                      useSafeArea: true,
                                      isDismissible: true,
                                      constraints: BoxConstraints(
                                        maxHeight:
                                            MediaQuery.sizeOf(context).height *
                                            .9,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(45),
                                          topRight: Radius.circular(45),
                                        ),
                                      ),
                                      builder: (context) {
                                        return RateBottomSheet(
                                          onSubmit:
                                              ({
                                                required double rating,
                                                String? review,
                                              }) async {},
                                          type: 'order',
                                        );
                                      },
                                    );
                                  } else {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (context) {
                                          return OrderDetailScreen(
                                            orderEntity: orderItem,
                                          );
                                        },
                                      ),
                                    );
                                  }
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Text(
                                    useRateOrder ? 'Rate order' : 'View order',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.primaryColor,
                                    ),
                                  ),
                                ),
                              ),

                              // Icon(
                              //   Icons.star_border,
                              //   color: AppColors.neutrals,
                              // ),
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
