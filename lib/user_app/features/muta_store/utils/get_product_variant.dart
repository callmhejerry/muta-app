import 'package:muta_app/user_app/features/muta_store/entities/product_details_entity.dart';

ProductVariantEntity? getProductVariantFromColorAndSize({
  required List<ProductVariantEntity> variants,
  required String color,
  required String size,
}) {
  color = color.toLowerCase();
  size = size.toLowerCase();

  final selectedProductColors = variants
      .where((v) => v.color.toLowerCase() == color)
      .toList();

  try {
    final value = selectedProductColors.firstWhere(
      (p) => p.size.toLowerCase() == size,
    );

    return value;
  } catch (e) {
    return null;
  }
}

List<String> getSizesFromSelectedColorVariant({
  required List<ProductVariantEntity> variants,
  required String selectedColor,
}) {
  return variants
      .where((v) => v.color.toLowerCase() == selectedColor.toLowerCase())
      .map((sv) => sv.size)
      .toList();
}

List<String> getVariantColors({required List<ProductVariantEntity> variants}) {
  return variants.map((v) => v.color.toLowerCase()).toList();
}
