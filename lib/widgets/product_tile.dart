import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../datas/product_data.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../screens/product_details_screen.dart';

class ProductTile extends StatelessWidget {
  final Product product;
  const ProductTile({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailsScreen(product: product, images: product.images),
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(8),
                ),
                height: 180,
                child: Image.asset(product.images[0], fit: BoxFit.cover),
              ),
              Positioned(
                bottom: 8,
                right: 8,
                child: GestureDetector(
                  onTap: () {
                    if (product.sizes.values.every((stock) => stock == 0)) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('All sizes out of stock')),
                      );
                      return;
                    }
                    Provider.of<CartProvider>(context, listen: false)
                        .addToCart(product, size: product.sizes.keys.firstWhere((size) => product.sizes[size]! > 0));
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('${product.name} added to cart')));
                  },
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4)],
                    ),
                    child: const Icon(FontAwesomeIcons.cartShopping, size: 16, color: Colors.deepOrange),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(product.name, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text('₹ ${product.price}', style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.deepOrange)),
        ],
      ),
    );
  }
}
