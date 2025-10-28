import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/widgets/rate_bottom_sheet.dart';
import 'package:muta_app/features/muta_store/data/respository/product_repository.dart';
import 'package:muta_app/features/muta_store/presentation/widgets/thank_you_for_rating_bottom_sheet.dart';
import 'package:muta_app/locator.dart';

Future<void> showRatingBottomSheet(
  BuildContext context, {
  required String productId,
}) async {
  return showModalBottomSheet(
    context: context,
    builder: (context) {
      return RateBottomSheet(
        type: "order",
        onSubmit: ({required double rating, String? review}) async {
          final productRepo = sl.get<ProductRepository>();
          await productRepo.rateProduct(
            productId: productId,
            rating: rating,
            review: review,
          );
          if (context.mounted) {
            context.pop();
            showModalBottomSheet(
              context: context,
              builder: (context) {
                return ThankYouForRatingBottomSheet();
              },
            );
          }
        },
      );
    },
  );
}
