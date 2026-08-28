import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/user_app/features/muta_store/entities/product_entity.dart';

class ProductKeyFeatures extends StatelessWidget {
  const ProductKeyFeatures({super.key, required this.productEntity});

  final ProductEntity productEntity;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Key Features',
          style: AppText.smallText.copyWith(fontWeight: FontWeight.w600),
        ),
        Gap(2),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: List.generate(
            productEntity.productDetailsEntity.features.length,
            (index) {
              final feature = productEntity.productDetailsEntity.features[index]
                  .trim();
              return Text("• $feature");
            },
          ),
        ),
      ],
    );
  }
}

class ProductDescriptionSection extends StatelessWidget {
  const ProductDescriptionSection({super.key, required this.productEntity});

  final ProductEntity productEntity;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Description',
          style: AppText.smallText.copyWith(fontWeight: FontWeight.w600),
        ),
        Gap(2),
        Text(
          productEntity.description,
          style: AppText.smallText.copyWith(color: AppColors.neutrals),
        ),
      ],
    );
  }
}
