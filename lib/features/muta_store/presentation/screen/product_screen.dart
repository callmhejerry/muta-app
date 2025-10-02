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
import 'package:muta_app/features/muta_store/entities/cart_item_entity.dart';
import 'package:muta_app/features/muta_store/entities/product_entity.dart';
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

  ValueNotifier<int> selectedSizeIndex = ValueNotifier(0);
  ValueNotifier<int> selectedColorIndex = ValueNotifier(0);

  late final CartBloc cartBloc;

  int itemCount = 0;

  @override
  void initState() {
    super.initState();
    productEntity = widget.product;
    pageController = PageController();
    cartBloc = context.read<CartBloc>();

    itemCount = cartBloc.getProductVariantQuantity(
      productEntity.id,
      productEntity.productDetailsEntity.colors.isEmpty
          ? null
          : productEntity
              .productDetailsEntity
              .colors[selectedColorIndex.value]
              .hexCode,
      productEntity.productDetailsEntity.sizes.isEmpty
          ? null
          : productEntity.productDetailsEntity.sizes[selectedSizeIndex.value],
    );

    selectedSizeIndex.addListener(() {
      itemCount = cartBloc.getProductVariantQuantity(
        productEntity.id,
        productEntity.productDetailsEntity.colors.isEmpty
            ? null
            : productEntity
                .productDetailsEntity
                .colors[selectedColorIndex.value]
                .hexCode,
        productEntity.productDetailsEntity.sizes.isEmpty
            ? null
            : productEntity.productDetailsEntity.sizes[selectedSizeIndex.value],
      );
      setState(() {});
    });

    selectedColorIndex.addListener(() {
      itemCount = cartBloc.getProductVariantQuantity(
        productEntity.id,
        productEntity.productDetailsEntity.colors.isEmpty
            ? null
            : productEntity
                .productDetailsEntity
                .colors[selectedColorIndex.value]
                .hexCode,
        productEntity.productDetailsEntity.sizes.isEmpty
            ? null
            : productEntity.productDetailsEntity.sizes[selectedSizeIndex.value],
      );
      setState(() {});
    });
  }

  @override
  void dispose() {
    pageController.dispose();
    selectedSizeIndex.dispose();
    selectedColorIndex.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(left: 20, right: 20, top: 22, bottom: 17),
          child: BlocBuilder<CartBloc, CartState>(
            builder: (context, state) {
              return Row(
                children: [
                  Expanded(
                    child: AppSecondaryButton(
                      height: 46,
                      child: Text('Add to Cart', style: AppText.secButtonText),
                      onTap: () {
                        cartBloc.add(
                          AddToCart(
                            product: productEntity,
                            selectedColor:
                                productEntity
                                        .productDetailsEntity
                                        .colors
                                        .isNotEmpty
                                    ? productEntity
                                        .productDetailsEntity
                                        .colors[selectedColorIndex.value]
                                        .hexCode
                                    : null,
                            selectedSize:
                                productEntity
                                        .productDetailsEntity
                                        .sizes
                                        .isNotEmpty
                                    ? productEntity
                                        .productDetailsEntity
                                        .sizes[selectedSizeIndex.value]
                                    : null,
                          ),
                        );
                      },
                    ),
                  ),
                  Gap(21),
                  InkWell(
                    onTap: () {
                      if (itemCount > 0) {
                        cartBloc.add(
                          UpdateCartItemQuantity(
                            cartItemId: CartItemEntity.generateCartItemId(
                              productEntity.id,
                              productEntity
                                      .productDetailsEntity
                                      .colors
                                      .isNotEmpty
                                  ? productEntity
                                      .productDetailsEntity
                                      .colors[selectedColorIndex.value]
                                      .hexCode
                                  : null,
                              productEntity
                                      .productDetailsEntity
                                      .sizes
                                      .isNotEmpty
                                  ? productEntity
                                      .productDetailsEntity
                                      .sizes[selectedSizeIndex.value]
                                  : null,
                            ),
                            quantity: itemCount - 1,
                          ),
                        );
                      }
                    },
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
                    onTap: () {
                      cartBloc.add(
                        AddToCart(
                          product: productEntity,
                          selectedColor:
                              productEntity
                                      .productDetailsEntity
                                      .colors
                                      .isNotEmpty
                                  ? productEntity
                                      .productDetailsEntity
                                      .colors[selectedColorIndex.value]
                                      .hexCode
                                  : null,
                          selectedSize:
                              productEntity
                                      .productDetailsEntity
                                      .sizes
                                      .isNotEmpty
                                  ? productEntity
                                      .productDetailsEntity
                                      .sizes[selectedSizeIndex.value]
                                  : null,
                          quantity: itemCount + 1,
                        ),
                      );
                    },
                    child: Icon(
                      Icons.add_circle_outline,
                      color: AppColors.primaryColor,
                      size: 28,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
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
          Badge(
            backgroundColor: Colors.deepOrange,
            label: Text('3'),
            offset: Offset(3, 11),
            textStyle: TextStyle(
              color: Colors.white,
              fontSize: 8,
              fontWeight: FontWeight.w600,
            ),
            child: Icon(Icons.shopping_cart_outlined),
          ),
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
                          productEntity.productDetailsEntity.images.length + 1,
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
                  Text(
                    '₦${productEntity.price}',
                    style: TextStyle(
                      fontSize: 27,
                      color: AppColors.neutrals,
                      fontWeight: FontWeight.bold,
                    ),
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
                        spacing: 20,
                        children: List.generate(
                          productEntity.productDetailsEntity.colors.length,
                          (index) {
                            final colors =
                                productEntity.productDetailsEntity.colors
                                    .map((color) => color.hexCode.toColor())
                                    .toList();
                            return InkWell(
                              onTap: () {
                                selectedColorIndex.value = index;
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
                          },
                        ),
                      );
                    },
                  ),
                  Gap(24),
                  Text(
                    'Category: ${productEntity.productDetailsEntity.category} | Quantity in stock: ${productEntity.productDetailsEntity.stock}',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                  Gap(20),
                  if (productEntity.productDetailsEntity.sizes.isNotEmpty) ...[
                    SizedBox(
                      height: 56,
                      child: ValueListenableBuilder(
                        valueListenable: selectedSizeIndex,
                        builder: (context, value, child) {
                          return ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              final size =
                                  productEntity.productDetailsEntity.sizes;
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
                                    border: Border.all(
                                      color:
                                          selectedColorIndex.value == index
                                              ? Colors.transparent
                                              : Colors.black,
                                    ),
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
                            itemCount:
                                productEntity.productDetailsEntity.sizes.length,
                          );
                        },
                      ),
                    ),
                    Gap(20),
                  ],
                  Text(
                    'Description',
                    style: AppText.smallText.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Gap(2),
                  Text(
                    productEntity.description,
                    style: AppText.smallText.copyWith(
                      color: AppColors.neutrals,
                    ),
                  ),
                  Gap(16),
                  if (productEntity.productDetailsEntity.features.isNotEmpty)
                    Text(
                      'Key Features',
                      style: AppText.smallText.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  Gap(2),
                  Column(
                    children: List.generate(
                      productEntity.productDetailsEntity.features.length,
                      (index) {
                        final feature =
                            productEntity.productDetailsEntity.features[index];
                        return Text("• $feature");
                      },
                    ),
                  ),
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
