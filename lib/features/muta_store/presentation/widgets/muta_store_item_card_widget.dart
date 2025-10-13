import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/int_extention.dart';
import 'package:muta_app/features/muta_store/bloc/favorite_product_bloc/favorite_product_bloc.dart';
import 'package:muta_app/features/muta_store/bloc/favorite_product_bloc/favorite_product_bloc_event.dart';
import 'package:muta_app/features/muta_store/entities/cart_item_entity.dart';
import 'package:muta_app/features/muta_store/entities/product_entity.dart';
import 'package:muta_app/features/muta_store/presentation/screen/product_screen.dart';
import 'package:provider/provider.dart';

class MutaStoreItemCardWidget extends StatelessWidget {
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
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.pushNamed(ProductScreen.name, extra: productEntity.toJson());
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
                  if (productEntity.productImage == null)
                    Image.asset(
                      'assets/images/shoe.jpg',
                      height: 115,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    )
                  else
                    CachedNetworkImage(
                      imageUrl: productEntity.productImage!,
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
                            productEntity.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.smallText.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Gap(8),
                          Expanded(
                            child: Text(
                              productEntity.description,
                              maxLines: 5,
                              overflow: TextOverflow.ellipsis,
                              style: AppText.tinyText.copyWith(
                                color: Color(0xff4B5563),
                              ),
                            ),
                          ),
                          Gap(9),
                          Row(
                            children: [
                              Expanded(
                                child: FittedBox(
                                  alignment: Alignment.centerLeft,
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    price ??
                                        productEntity.price.formatToNaira(),
                                    style: TextStyle(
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
                listenable: productEntity,
                builder: (context, _) {
                  return InkWell(
                    onTap: () {
                      final favBloc = context.read<FavoriteProductBloc>();
                      final shouldAdd = !productEntity.isFavorite;
                      productEntity.toggleFavorite(shouldAdd);
                      favBloc.add(
                        FavoriteProductBlocEventAddOrRemoveProductToFavorites(
                          productEntity: productEntity,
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
                        productEntity.isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color:
                            productEntity.isFavorite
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
