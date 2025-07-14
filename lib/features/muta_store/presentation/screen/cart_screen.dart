import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/custom_popup_menu.dart';
import 'package:muta_app/features/muta_store/entities/product_entity.dart';
import 'package:muta_app/features/muta_store/presentation/screen/select_payment_screen.dart';
import 'package:muta_app/features/muta_store/presentation/widgets/muta_store_item_card_widget.dart';
import 'package:muta_app/features/muta_store/presentation/widgets/sort_products_popup_menu.dart';

class CartScreen extends StatefulWidget {
  static const name = 'cart';
  static const path = 'cart';

  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final popupMenuController = CustomPopupMenuController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 10),
        child: SafeArea(
          top: false,
          child: AppPrimaryButton(
            child: Text('Checkout (₦100,000)', style: AppText.buttonText),
            onTap: () {
              context.pushNamed(SelectPaymentScreen.name);
            },
          ),
        ),
      ),
      appBar: AppBar(
        title: Text('Cart'),
        actions: [
          CustomPopupMenu(
            popupMenuController: popupMenuController,
            relativePosition: Offset(-150, 35), // Fixed position
            width: 176,
            height: 246,
            backgroundColor: Colors.white,
            borderRadius: 7,
            border: Border.all(color: Color(0xffD1D5DB)),
            boxShadow: [
              BoxShadow(
                offset: Offset(0, 4),
                color: Colors.black.withValues(alpha: .16),
                blurRadius: 4,
              ),
            ],
            content: SortProductsPopupMenu(),
            child: Padding(
              padding: const EdgeInsets.all(4.0),
              child: SvgPicture.asset('assets/svgs/sort.svg'),
            ),
          ),
          Gap(20),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: CustomScrollView(
            slivers: [
              SliverGrid.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisExtent: 304,
                  mainAxisSpacing: 20,
                ),
                itemCount: ProductEntity.samples.length,
                itemBuilder: (context, index) {
                  final product = ProductEntity.samples[index];
                  return MutaStoreItemCardWidget(productEntity: product);
                },
              ),
              SliverGap(30),
              SliverToBoxAdapter(
                child: Center(
                  child: AppSecondaryButton(
                    height: 41,
                    width: 102,
                    onTap: () {},
                    child: Text(
                      'Load more',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              SliverGap(20),
            ],
          ),
        ),
      ),
    );
  }
}
