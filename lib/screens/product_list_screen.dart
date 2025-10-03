import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../datas/banner_data.dart';
import '../datas/product_data.dart';
import '../widgets/banner_productScreen.dart';
import '../widgets/customBottomNavBar.dart';
import '../widgets/product_tile.dart';
import '../providers/cart_provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  int _currentIndex = 0;

  void _onTap(int index) {
    setState(() {
      _currentIndex = index;
    });
    if (index == 2) Navigator.pushNamed(context, '/cart');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 30, 20, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Welcome Back',
                            style: TextStyle(
                                fontWeight: FontWeight.w800, fontSize: 15)),
                        SizedBox(height: 2),
                        Text('User Name',
                            style: TextStyle(
                                fontWeight: FontWeight.w500, fontSize: 13)),
                      ],
                    ),
                    Icon(FontAwesomeIcons.bell),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 160,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: banners.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(width: 10),
                            itemBuilder: (context, index) {
                              return BannerProductscreen(
                                  banner: banners[index]);
                            },
                          ),
                        ),
                        const SizedBox(height: 25),
                        const Text('Products',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.w700)),
                        GridView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: products.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            childAspectRatio: 0.75,
                          ),
                          itemBuilder: (context, index) {
                            return ProductTile(product: products[index]);
                          },
                        ),
                        const SizedBox(height: 90),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          CustomBottomNavbar(currentIndex: _currentIndex, onTap: _onTap),
        ],
      ),
    );
  }
}
