import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/utils/int_extention.dart';
import 'package:muta_app/shared_features/muta_store/bloc/cart_bloc/cart_bloc.dart';
import 'package:muta_app/shared_features/muta_store/bloc/cart_bloc/cart_bloc_event.dart';
import 'package:muta_app/shared_features/muta_store/bloc/favorite_product_bloc/favorite_product_bloc.dart';
import 'package:muta_app/shared_features/muta_store/bloc/favorite_product_bloc/favorite_product_bloc_event.dart';
import 'package:muta_app/shared_features/muta_store/entities/cart_item_entity.dart';
import 'package:muta_app/shared_features/muta_store/entities/product_entity.dart';
import 'package:muta_app/shared_features/muta_store/presentation/routes/coach_muta_store_route.dart';

import '../../bloc/cart_bloc/cart_bloc_state.dart';
import '../routes/muta_store_routes.dart';

class MutaStoreItemCardWidget extends StatefulWidget {
  final ProductEntity productEntity;
  final String? price;
  final CartItemEntity? cartItemEntity;
  const MutaStoreItemCardWidget({
    super.key,
    required this.productEntity,
    required this.cartItemEntity,
    required this.price,
  });

  @override
  State<MutaStoreItemCardWidget> createState() =>
      _MutaStoreItemCardWidgetState();
}

class _MutaStoreItemCardWidgetState extends State<MutaStoreItemCardWidget> {
  late final CartBloc cartBloc;

  @override
  void initState() {
    super.initState();
    cartBloc = context.read<CartBloc>();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        switch (AppConfig.userType) {
          case .user:
            ProductRoute($extra: widget.productEntity.toJson()).push(context);
            break;
          case .coach:
            CoachProductRoute(
              $extra: widget.productEntity.toJson(),
            ).push(context);
        }
      },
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
                  if (widget.productEntity.productImage == null)
                    Image.asset(
                      'assets/images/shoe.jpg',
                      height: 115,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    )
                  else
                    CachedNetworkImage(
                      imageUrl: widget.productEntity.productImage!,
                      height: 115,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorWidget: (context, url, error) => Image.asset(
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
                            widget.productEntity.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.smallText.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Gap(8),
                          Expanded(
                            child: Text(
                              widget.productEntity.description,
                              maxLines: 5,
                              overflow: TextOverflow.ellipsis,
                              style: AppText.tinyText.copyWith(
                                color: Color(0xff4B5563),
                              ),
                            ),
                          ),
                          Gap(9),
                          if (widget.cartItemEntity != null)
                            BlocBuilder<CartBloc, CartState>(
                              builder: (context, state) {
                                final itemCount = cartBloc
                                    .getProductVariantQuantity(
                                      widget.cartItemEntity!.variantEntity.id,
                                    );

                                final price =
                                    widget.cartItemEntity!.variantEntity.price *
                                    widget.cartItemEntity!.quantity;
                                return Column(
                                  spacing: 10,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            if (itemCount > 0) {
                                              cartBloc.add(
                                                UpdateCartItemQuantity(
                                                  quantity: itemCount - 1,
                                                  productVariantEntity: widget
                                                      .cartItemEntity!
                                                      .variantEntity,
                                                  updateBackend: true,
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
                                        Spacer(),
                                        Text("$itemCount"),
                                        Spacer(),
                                        InkWell(
                                          onTap: () {
                                            cartBloc.add(
                                              UpdateCartItemQuantity(
                                                productVariantEntity: widget
                                                    .cartItemEntity!
                                                    .variantEntity,
                                                quantity: itemCount + 1,
                                                updateBackend: true,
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
                                    ),
                                    FittedBox(
                                      alignment: Alignment.centerLeft,
                                      fit: BoxFit.scaleDown,
                                      child: Text(
                                        price.formatToNaira(),
                                        style: TextStyle(
                                          fontFamilyFallback: [
                                            'Inter',
                                            'Roboto',
                                            'AlbertSans',
                                          ],
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xff0A3E7A),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          if (widget.cartItemEntity == null) ...[
                            Gap(10),
                            Row(
                              children: [
                                Expanded(
                                  child: FittedBox(
                                    alignment: Alignment.centerLeft,
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      " ${widget.price ?? widget.productEntity.price.formatToNaira()}",
                                      style: TextStyle(
                                        fontFamilyFallback: [
                                          'Inter',
                                          'Roboto',
                                          'AlbertSans',
                                        ],
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xff0A3E7A),
                                      ),
                                    ),
                                  ),
                                ),
                                Gap(20),
                                Icon(Icons.add_shopping_cart_outlined),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 10,
              right: 10,
              child: ListenableBuilder(
                listenable: widget.productEntity,
                builder: (context, _) {
                  return InkWell(
                    onTap: () {
                      final favBloc = context.read<FavoriteProductBloc>();
                      final shouldAdd = !widget.productEntity.isFavorite;
                      widget.productEntity.toggleFavorite(shouldAdd);
                      favBloc.add(
                        FavoriteProductBlocEventAddOrRemoveProductToFavorites(
                          productEntity: widget.productEntity,
                          shouldAdd: shouldAdd,
                        ),
                      );
                    },
                    child: Container(
                      height: 24,
                      width: 24,
                      // padding: EdgeInsets.all(5),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: .5),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        widget.productEntity.isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: widget.productEntity.isFavorite
                            ? Colors.red
                            : Colors.white,
                        size: 14,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
