import 'package:flutter/material.dart';

class ProductCategoriesScreen extends StatelessWidget {
  static const name = 'product-categories-screen';
  static const path = 'product-categories';

  final String categoryId;
  final String categoryName;

  const ProductCategoriesScreen({
    super.key,
    required this.categoryId,
    required this.categoryName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(categoryName)),
      body: CustomScrollView(slivers: []),
    );
  }
}
