import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../datas/product_data.dart';
import '../providers/cart_provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ProductDetailsScreen extends StatefulWidget {
  final Product product;
  final List<String> images;

  const ProductDetailsScreen({super.key, required this.product, required this.images});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int _currentIndex = 0;
  String? _selectedSize;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            height: 55,
            child: ElevatedButton.icon(
              onPressed: () {
                if (_selectedSize == null) {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(const SnackBar(content: Text('Please select a size')));
                  return;
                }
                if (widget.product.sizes[_selectedSize!] == 0) {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(const SnackBar(content: Text('Selected size is out of stock')));
                  return;
                }
                Provider.of<CartProvider>(context, listen: false)
                    .addToCart(widget.product, size: _selectedSize!);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${widget.product.name} ($_selectedSize) added to cart')),
                );
              },
              icon: const Icon(FontAwesomeIcons.cartShopping, color: Colors.white),
              label: const Text("Add to Cart",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Image slider
            Stack(
              children: [
                SizedBox(
                  height: 300,
                  child: PageView.builder(
                    itemCount: widget.images.length,
                    onPageChanged: (index) => setState(() => _currentIndex = index),
                    itemBuilder: (context, index) => Image.asset(widget.images[index], fit: BoxFit.cover),
                  ),
                ),
                // Page indicator
                Positioned(
                  bottom: 10,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(widget.images.length,
                        (index) => Container(
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: _currentIndex == index ? 12 : 8,
                              height: _currentIndex == index ? 12 : 8,
                              decoration: BoxDecoration(
                                  color: _currentIndex == index ? Colors.white : Colors.white54,
                                  shape: BoxShape.circle),
                            )),
                  ),
                ),
                // Back & Cart buttons
                Positioned(
                  top: 0,
                  left: 16,
                  right: 16,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.7), shape: BoxShape.circle),
                          child: const Icon(Icons.arrow_back, size: 28),
                        ),
                      ),
                      Consumer<CartProvider>(
                        builder: (context, cart, child) {
                          return Stack(
                            children: [
                              GestureDetector(
                                onTap: () => Navigator.pushNamed(context, '/cart'),
                                child: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.7), shape: BoxShape.circle),
                                  child: const Icon(FontAwesomeIcons.cartShopping,
                                      size: 28, color: Colors.deepOrange),
                                ),
                              ),
                              if (cart.items.isNotEmpty)
                                Positioned(
                                  right: 0,
                                  top: 0,
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                                    child: Text(cart.totalItems.toString(),
                                        style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.product.name,
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('₹ ${widget.product.price}',
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.deepOrange)),
                        Row(
                          children: [
                            const Icon(Icons.star, color: Colors.amber, size: 20),
                            const SizedBox(width: 4),
                            Text(widget.product.rating.toString(), style: const TextStyle(fontSize: 16)),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(widget.product.description ?? "No description available",
                        style: const TextStyle(fontSize: 16, color: Colors.grey)),
                    const SizedBox(height: 16),
                    const Text("Select Size", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 45,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: widget.product.sizes.entries.map((entry) {
                          final size = entry.key;
                          final stock = entry.value;
                          final isSelected = _selectedSize == size;
                          return GestureDetector(
                            onTap: stock > 0 ? () => setState(() => _selectedSize = size) : null,
                            child: Container(
                              margin: const EdgeInsets.only(right: 12),
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                              decoration: BoxDecoration(
                                  color: isSelected
                                      ? Colors.deepOrange
                                      : (stock > 0 ? Colors.grey[200] : Colors.grey[400]),
                                  borderRadius: BorderRadius.circular(8)),
                              child: Text(size,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: isSelected ? Colors.white : Colors.black,
                                    decoration: stock == 0 ? TextDecoration.lineThrough : null,
                                  )),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
