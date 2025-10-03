import 'package:flutter/material.dart';
import '../models/banner_model.dart';

class BannerProductscreen extends StatelessWidget {
  final BannerModel banner;

  const BannerProductscreen({super.key, required this.banner});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      width: 320,
      decoration: BoxDecoration(
        color: Color(banner.colorValue),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 13,
            right: -15,
            child: Image.asset(
              banner.imagePath,
              fit: BoxFit.contain,
              height: 170,
            ),
          ),
          Positioned(
            left: 20,
            top: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  banner.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  banner.subtitle,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 20,
            left: 20,
            child: Container(
              height: 30,
              width: 100,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(5),
              ),
              child: Center(
                child: Text(
                  banner.buttonText,
                  style: TextStyle(
                    color: Color(banner.colorValue),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
