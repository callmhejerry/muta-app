import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class ProductScreen extends StatefulWidget {
  static const name = 'product';
  static const path = '/product';
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  late final PageController pageController;

  @override
  void initState() {
    super.initState();
    pageController = PageController();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(left: 20, right: 20, top: 22, bottom: 17),
          child: Row(
            children: [
              Expanded(
                child: AppSecondaryButton(
                  height: 46,
                  child: Text('Add to Cart', style: AppText.secButtonText),
                  onTap: () {},
                ),
              ),
              Gap(21),
              Icon(
                Icons.remove_circle_outline,
                color: AppColors.primaryColor,
                size: 28,
              ),
              Gap(18),
              Text("2"),
              Gap(18),
              Icon(
                Icons.add_circle_outline,
                color: AppColors.primaryColor,
                size: 28,
              ),
            ],
          ),
        ),
      ),
      appBar: AppBar(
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
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        return Container(
                          color: Color(0xffF3F4F6),
                          child: Image.asset('assets/images/shoe.jpg'),
                        );
                      },
                    ),
                  ),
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
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 14,
                    child: Center(
                      child: SmoothPageIndicator(
                        controller: pageController,
                        count: 5,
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
                  Text('Nike Air Jordan', style: AppText.bodyLarge),
                  Text(
                    '₦25,000',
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
                        '4.5 | 1.1k reviews',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Gap(20),
                  Row(
                    spacing: 20,
                    children: List.generate(5, (index) {
                      final colors = [
                        Colors.blueAccent,
                        Colors.greenAccent,
                        Colors.teal,
                        Colors.purpleAccent,
                        Colors.limeAccent,
                      ];
                      return Container(
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                          color: colors[index],
                          shape: BoxShape.circle,
                        ),
                      );
                    }),
                  ),
                  Gap(24),
                  Row(
                    children: [
                      Text(
                        'Category: Shoes | Quantity in stock: ',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        '5',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: AppColors.neutrals,
                        ),
                      ),
                    ],
                  ),
                  Gap(35),
                  SizedBox(
                    height: 56,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        final size = [41, 42, 43, 44, 45];
                        return Container(
                          height: 56,
                          width: 56,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(color: Colors.black),
                          ),
                          child: Center(child: Text(size[index].toString())),
                        );
                      },
                      separatorBuilder: (context, index) => Gap(16),
                      itemCount: 5,
                    ),
                  ),
                  Gap(35),
                  Text(
                    'Description',
                    style: AppText.smallText.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Gap(2),
                  Text(
                    'Elevate your style and performance with the Nike Air Max Pulse. These sleek kicks feature a breathable mesh upper, responsive cushioning, and a durable rubber outsole. Perfect for running, training, or everyday wear, the Air Max Pulse delivers comfort and support with every step.',
                    style: AppText.smallText.copyWith(
                      color: AppColors.neutrals,
                    ),
                  ),
                  Gap(16),
                  Text(
                    'Key Features',
                    style: AppText.smallText.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Gap(2),
                  Text(
                    '''Air Max Cushioning: Provides a smooth ride and responsive feel\n'''
                    '''Breathable Mesh Upper: Keeps feet cool and dry\n'''
                    '''Durable Rubber Outsole: Offers traction and long-lasting wear''',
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
