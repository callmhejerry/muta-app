import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/search_input_decoration.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/muta_store/presentation/screen/favorite_screen.dart';
import 'package:muta_app/features/muta_store/presentation/widgets/muta_store_item_card_widget.dart';

class MutaStoreScreen extends StatelessWidget {
  static const name = 'muta-store';
  static const path = '/muta-store';
  const MutaStoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Muta Store'),
        actions: [
          InkWell(
            onTap: () {
              context.pushNamed(FavoriteProductScreen.name);
            },
            child: Badge(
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
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(7),
                child: SizedBox(
                  height: 117,
                  width: double.infinity,
                  child: Stack(
                    children: [
                      Image.asset(
                        'assets/images/store-image.jpg',
                        width: double.infinity,
                        height: 117,
                        fit: BoxFit.cover,
                      ),
                      Positioned.fill(
                        child: ColoredBox(
                          color: Color(0xff00397B).withValues(alpha: .8),
                        ),
                      ),
                      Positioned.fill(
                        child: Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 35),
                            child: Text(
                              'Shop premium gear to support your fitness journey.',
                              textAlign: TextAlign.center,
                              style: AppText.bodyBase.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SliverGap(24),
            SliverToBoxAdapter(
              child: TextField(
                decoration: searchInputDecoration(
                  hintText: 'Search workout plans',
                ),
              ),
            ),
            SliverGap(24),
            SliverToBoxAdapter(
              child: Text(
                'Categories',
                style: AppText.smallText.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
            SliverGap(8),
            SliverGrid.builder(
              itemCount: 6,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisExtent: 39,
                mainAxisSpacing: 13,
              ),
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {},
                  child: Container(
                    height: 39,
                    decoration: BoxDecoration(
                      color: Color(0xffE5E7F3),
                      borderRadius: BorderRadius.circular(7),
                      border: Border.all(color: Color(0xffD1D5DB)),
                    ),
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(vertical: 11),
                    child: FittedBox(
                      child: Text('Weight Loss Plans', style: AppText.tinyText),
                    ),
                  ),
                );
              },
            ),
            SliverGap(24),
            SliverToBoxAdapter(
              child: Row(
                children: [
                  Text(
                    'All Items',
                    style: AppText.smallText.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Spacer(),
                  SvgPicture.asset('assets/svgs/filter.svg'),
                  Gap(23),
                  SvgPicture.asset('assets/svgs/sort.svg'),
                ],
              ),
            ),
            SliverGap(8),
            SliverGrid.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisExtent: 304,
                mainAxisSpacing: 20,
              ),
              itemCount: 6,
              itemBuilder: (context, index) {
                return MutaStoreItemCardWidget();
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
    );
  }
}
