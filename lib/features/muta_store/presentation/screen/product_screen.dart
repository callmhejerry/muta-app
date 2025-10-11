import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/int_extention.dart';
import 'package:muta_app/core/utils/string_extension.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/muta_store/bloc/cart_bloc/cart_bloc.dart';
import 'package:muta_app/features/muta_store/bloc/cart_bloc/cart_bloc_event.dart';
import 'package:muta_app/features/muta_store/bloc/cart_bloc/cart_bloc_state.dart';
import 'package:muta_app/features/muta_store/entities/product_details_entity.dart';
import 'package:muta_app/features/muta_store/entities/product_entity.dart';
import 'package:muta_app/features/muta_store/presentation/widgets/product_screen_widgets.dart';
import 'package:muta_app/features/muta_store/presentation/widgets/cart_items_badge.dart';
import 'package:muta_app/features/muta_store/utils/get_product_variant.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class ProductScreen extends StatefulWidget {
  static const name = 'product';
  static const path = '/product';

  final ProductEntity product;
  const ProductScreen({super.key, required this.product});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  late final PageController pageController;
  late final ProductEntity productEntity;

  late List<String> productColors;
  late List<String> productSizes;

  ValueNotifier<int> selectedSizeIndex = ValueNotifier(0);
  ValueNotifier<int> selectedColorIndex = ValueNotifier(0);
  late ValueNotifier<ProductVariantEntity?> selectedProductVariant;

  late final CartBloc cartBloc;

  int itemCount = 0;

  @override
  void initState() {
    super.initState();
    productEntity = widget.product;
    pageController = PageController();
    cartBloc = context.read<CartBloc>();

    productColors = productEntity.productDetailsEntity.options.colors;
    productSizes = getSizesFromSelectedColorVariant(
      variants: productEntity.productDetailsEntity.productVariants,
      selectedColor: productColors[selectedColorIndex.value],
    );

    selectedProductVariant = ValueNotifier(
      getProductVariantFromColorAndSize(
        variants: productEntity.productDetailsEntity.productVariants,
        color: productColors[selectedColorIndex.value],
        size: productSizes[selectedSizeIndex.value],
      ),
    );

    if (selectedProductVariant.value != null) {
      itemCount = cartBloc.getProductVariantQuantity(
        selectedProductVariant.value!.id,
      );
    }

    // listeners
    selectedProductVariant.addListener(productVariantListner);
    selectedColorIndex.addListener(colorListener);
    selectedSizeIndex.addListener(sizeListener);
  }

  void sizeListener() {
    selectedProductVariant.value = getProductVariantFromColorAndSize(
      variants: productEntity.productDetailsEntity.productVariants,
      color: productColors[selectedColorIndex.value],
      size: productSizes[selectedSizeIndex.value],
    );
  }

  void colorListener() {
    setState(() {
      productSizes = getSizesFromSelectedColorVariant(
        variants: productEntity.productDetailsEntity.productVariants,
        selectedColor: productColors[selectedColorIndex.value],
      );
    });

    // Ensure selected size index is within bounds after color change
    if (productSizes.isEmpty) {
      // no sizes -> no variant
      selectedSizeIndex.value = 0;
    } else if (selectedSizeIndex.value >= productSizes.length) {
      selectedSizeIndex.value = productSizes.length - 1;
    }

    // Update the selected product variant immediately for the new color.
    // This covers the case where selectedSizeIndex didn't change (so sizeListener won't fire).
    final variant =
        productSizes.isNotEmpty
            ? getProductVariantFromColorAndSize(
              variants: productEntity.productDetailsEntity.productVariants,
              color: productColors[selectedColorIndex.value],
              size: productSizes[selectedSizeIndex.value],
            )
            : null;
    selectedProductVariant.value = variant;

    print("Selected Color is ${productColors[selectedColorIndex.value]}");
  }

  void productVariantListner() {}

  @override
  void dispose() {
    selectedColorIndex.removeListener(colorListener);
    selectedProductVariant.removeListener(productVariantListner);
    selectedSizeIndex.removeListener(sizeListener);

    pageController.dispose();
    selectedSizeIndex.dispose();
    selectedColorIndex.dispose();
    selectedProductVariant.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: ValueListenableBuilder(
        valueListenable: selectedProductVariant,
        builder: (context, value, child) {
          if (value == null) return SizedBox.shrink();
          if (value.stock < 1) return SizedBox.shrink();

          return SafeArea(
            child: Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 22,
                bottom: 17,
              ),
              child: BlocBuilder<CartBloc, CartState>(
                builder: (context, state) {
                  final itemCount =
                      selectedProductVariant.value != null
                          ? cartBloc.getProductVariantQuantity(
                            selectedProductVariant.value!.id,
                          )
                          : 0;
                  return Row(
                    children: [
                      Expanded(
                        child: AppSecondaryButton(
                          height: 46,
                          isDisabled: selectedProductVariant.value == null,
                          onTap: () {
                            final productVariantToAdd =
                                selectedProductVariant.value!;
                            cartBloc.add(
                              AddToCart(
                                productEntity: productEntity,
                                productVariantEntity: productVariantToAdd,
                              ),
                            );
                          },
                          child: Text(
                            'Add to Cart',
                            style: AppText.secButtonText,
                          ),
                        ),
                      ),
                      if (selectedProductVariant.value != null && itemCount > 0)
                        Row(
                          children: [
                            Gap(21),
                            InkWell(
                              onTap:
                                  selectedProductVariant.value != null
                                      ? () {
                                        if (itemCount > 0) {
                                          cartBloc.add(
                                            UpdateCartItemQuantity(
                                              quantity: itemCount - 1,
                                              productVariantEntity:
                                                  selectedProductVariant.value!,
                                              updateBackend: true,
                                            ),
                                          );
                                        }
                                      }
                                      : null,
                              child: Icon(
                                Icons.remove_circle_outline,
                                color: AppColors.primaryColor,
                                size: 28,
                              ),
                            ),
                            Gap(18),
                            Text("$itemCount"),
                            Gap(18),
                            InkWell(
                              onTap:
                                  selectedProductVariant.value != null
                                      ? () {
                                        cartBloc.add(
                                          UpdateCartItemQuantity(
                                            productVariantEntity:
                                                selectedProductVariant.value!,
                                            quantity: itemCount + 1,
                                            updateBackend: true,
                                          ),
                                        );
                                      }
                                      : null,
                              child: Icon(
                                Icons.add_circle_outline,
                                color: AppColors.primaryColor,
                                size: 28,
                              ),
                            ),
                          ],
                        ),
                    ],
                  );
                },
              ),
            ),
          );
        },
      ),
      appBar: AppBar(
        surfaceTintColor: Colors.white,
        actions: [
          Badge(
            backgroundColor: Colors.deepOrange,
            label: Text('3'),
            offset: Offset(3, 11),
            textStyle: TextStyle(
              color: Colors.white,
              fontSize: 8,
              fontWeight: FontWeight.w600,
            ),
            child: Icon(Icons.favorite_outline),
          ),
          Gap(20),
          CartItemsBadge(),
          Gap(20),
          Badge(
            backgroundColor: Colors.deepOrange,
            label: Text('3'),
            offset: Offset(5, 8),
            textStyle: TextStyle(
              color: Colors.white,
              fontSize: 8,
              fontWeight: FontWeight.w600,
            ),
            child: SvgPicture.asset('assets/svgs/order.svg'),
          ),
          Gap(20),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 261,
              width: double.infinity,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: PageView.builder(
                      controller: pageController,
                      itemCount:
                          productEntity.productDetailsEntity.images.length,
                      itemBuilder: (context, index) {
                        final images = [
                          productEntity.productImage,
                          ...productEntity.productDetailsEntity.images,
                        ];
                        return Container(
                          color: Color(0xffF3F4F6),
                          child: CachedNetworkImage(
                            imageUrl: images[index] ?? '',
                            fit: BoxFit.fitHeight,
                            errorWidget:
                                (context, url, error) => Image.asset(
                                  'assets/images/shoe.jpg',
                                  fit: BoxFit.fitHeight,
                                ),
                          ),
                        );
                      },
                    ),
                  ),
                  if (productEntity.productDetailsEntity.images.isNotEmpty)
                    Positioned(
                      left: 14,
                      right: 14,
                      top: 0,
                      bottom: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                            onTap: () {
                              pageController.previousPage(
                                duration: Duration(milliseconds: 500),
                                curve: Curves.linear,
                              );
                            },
                            child: Container(
                              height: 34,
                              width: 34,
                              decoration: BoxDecoration(
                                color: Color(0xffD9D9D9),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.arrow_back_ios_new,
                                  color: Color(0xff737373),
                                  size: 16,
                                ),
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              pageController.nextPage(
                                duration: Duration(milliseconds: 500),
                                curve: Curves.linear,
                              );
                            },
                            child: Container(
                              height: 34,
                              width: 34,
                              decoration: BoxDecoration(
                                color: Color(0xffD9D9D9),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.arrow_forward_ios,
                                  color: Color(0xff737373),
                                  size: 16,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (productEntity.productDetailsEntity.images.length > 1)
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 14,
                      child: Center(
                        child: SmoothPageIndicator(
                          controller: pageController,
                          count:
                              productEntity.productDetailsEntity.images.length,
                          effect: WormEffect(
                            activeDotColor: Colors.black.withValues(alpha: .7),
                            dotColor: Colors.black.withValues(alpha: .2),
                            dotHeight: 9,
                            dotWidth: 9,
                            type: WormType.normal,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Gap(30),
                  Text(productEntity.name, style: AppText.bodyLarge),
                  ValueListenableBuilder(
                    valueListenable: selectedProductVariant,
                    builder: (context, value, child) {
                      return Text(
                        '₦${value?.price ?? productEntity.price}',
                        style: TextStyle(
                          fontSize: 27,
                          color: AppColors.neutrals,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    },
                  ),
                  Gap(10),
                  Row(
                    spacing: 6,
                    children: [
                      Icon(Icons.star, color: Colors.amber),
                      Text(
                        '${productEntity.productDetailsEntity.ratings} | ${productEntity.productDetailsEntity.reviews.formatNumber()} reviews',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Gap(20),
                  ValueListenableBuilder(
                    valueListenable: selectedColorIndex,
                    builder: (context, value, child) {
                      return Row(
                        spacing: 10,
                        children: List.generate(productColors.length, (index) {
                          final colors =
                              productColors
                                  .map((color) => color.parseColor())
                                  .toList();
                          return InkWell(
                            onTap: () {
                              selectedColorIndex.value = index;
                              selectedSizeIndex.value = 0;
                            },
                            child: Stack(
                              children: [
                                Container(
                                  height: 30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                    color: colors[index],
                                    border: Border.all(
                                      width: 4,
                                      color:
                                          value == index
                                              ? AppColors.primaryColor
                                              : Colors.transparent,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                if (value == index)
                                  Positioned.fill(
                                    child: Center(
                                      child: Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: 16,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          );
                        }),
                      );
                    },
                  ),
                  Gap(24),
                  ValueListenableBuilder(
                    valueListenable: selectedProductVariant,
                    builder: (context, value, child) {
                      return Text(
                        'Category: ${productEntity.productDetailsEntity.category} | Quantity in stock: ${value?.stock ?? 0}',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      );
                    },
                  ),
                  Gap(20),
                  if (productSizes.isNotEmpty) ...[
                    SizedBox(
                      height: 56,
                      child: ValueListenableBuilder(
                        valueListenable: selectedSizeIndex,
                        builder: (context, value, child) {
                          return ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              final size = productSizes;
                              return InkWell(
                                onTap: () {
                                  selectedSizeIndex.value = index;
                                },
                                child: Container(
                                  height: 56,
                                  width: 56,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    color:
                                        value == index
                                            ? Colors.black
                                            : Colors.white,
                                    border: Border.all(color: Colors.black),
                                  ),
                                  child: Center(
                                    child: Text(
                                      size[index],
                                      style: TextStyle(
                                        color:
                                            value == index
                                                ? Colors.white
                                                : Colors.black,
                                        fontSize: 17,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                            separatorBuilder: (context, index) => Gap(16),
                            itemCount: productSizes.length,
                          );
                        },
                      ),
                    ),
                    Gap(20),
                  ],
                  ProductDescriptionSection(productEntity: productEntity),
                  Gap(16),
                  if (productEntity.productDetailsEntity.features.isNotEmpty)
                    ProductKeyFeatures(productEntity: productEntity),
                  Gap(8),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
