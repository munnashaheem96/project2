import 'package:flutter/material.dart';
import '../models/banner_model.dart';

List<BannerModel> banners = [
  BannerModel(
    title: 'New Collection',
    subtitle: 'Discount 40% for the first \npurchase',
    buttonText: 'Shop Now',
    imagePath: 'assets/images/shoes1.png',
    colorValue: Colors.blue.value,
  ),
  BannerModel(
    title: 'Summer Sale',
    subtitle: 'Up to 50% off',
    buttonText: 'Grab Now',
    imagePath: 'assets/images/shoes1.png',
    colorValue: Colors.orange.value,
  ),
];
