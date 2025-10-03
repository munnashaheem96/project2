import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart'; // ensure you imported correctly
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CustomBottomNavbar extends StatefulWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNavbar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  State<CustomBottomNavbar> createState() => _CustomBottomNavbarState();
}

class _CustomBottomNavbarState extends State<CustomBottomNavbar> {
  // 👉 Instead of IconData, we keep a list of HugeIcon widgets
  final List<Widget> _icons = [
    const HugeIcon(icon: HugeIcons.strokeRoundedHome01, color: Colors.grey, size: 26),
    const HugeIcon(icon: HugeIcons.strokeRoundedSearch01, color: Colors.grey, size: 26),
    const HugeIcon(icon: HugeIcons.strokeRoundedShoppingCart01, color: Colors.grey, size: 26),
    const HugeIcon(icon: HugeIcons.strokeRoundedUser, color: Colors.grey, size: 26),
  ];

  final List<String> _labels = ['Home', 'Search', 'Cart', 'Profile'];

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Positioned(
      left: 20,
      right: 20,
      bottom: 20,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            height: 70,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.6),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(_icons.length, (index) {
                final isSelected = widget.currentIndex == index;

                return GestureDetector(
                  onTap: () {
                    widget.onTap(index);
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          // render HugeIcon with dynamic color/size
                          HugeIcon(
                            icon: (index == 0)
                                ? HugeIcons.strokeRoundedHome01
                                : (index == 1)
                                    ? HugeIcons.strokeRoundedSearch01
                                    : (index == 2)
                                        ? HugeIcons.strokeRoundedShoppingCart01
                                        : HugeIcons.strokeRoundedUser,
                            color: isSelected ? Colors.blue : Colors.grey,
                            size: isSelected ? 30 : 26,
                          ),

                          // ✅ Show badge only for Cart
                          if (index == 2 && cart.totalItems > 0)
                            Positioned(
                              right: -8,
                              top: -6,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  '${cart.totalItems}', // total quantity
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                      if (isSelected) const SizedBox(height: 4),
                      if (isSelected)
                        Text(
                          _labels[index],
                          style: const TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                    ],
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
