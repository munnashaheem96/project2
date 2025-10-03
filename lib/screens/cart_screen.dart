import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../widgets/customBottomNavBar.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 30, 20, 90),
            child: Column(
              children: [
                // Top AppBar
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                        icon: const Icon(FontAwesomeIcons.arrowLeft),
                        onPressed: () => Navigator.pop(context)),
                    const Text('My Cart',
                        style:
                            TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
                    const Icon(FontAwesomeIcons.bell),
                  ],
                ),
                const SizedBox(height: 20),

                // Cart Items
                Expanded(
                  child: cart.items.isEmpty
                      ? const Center(child: Text("Your cart is empty"))
                      : ListView.builder(
                          itemCount: cart.items.length,
                          itemBuilder: (context, index) {
                            final item = cart.items[index];
                            final product = item.product;
                            final stock = product.sizes[item.size] ?? 0;
                            return Dismissible(
                              key: Key('${product.name}-${item.size}'),
                              onDismissed: (_) => cart.removeFromCart(item),
                              background: Container(
                                color: Colors.red,
                                alignment: Alignment.centerRight,
                                padding: const EdgeInsets.only(right: 20),
                                child: const Icon(Icons.delete, color: Colors.white),
                              ),
                              child: Container(
                                height: 130,
                                margin: const EdgeInsets.only(bottom: 16),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: [
                                    BoxShadow(
                                        color: Colors.black.withOpacity(0.05),
                                        blurRadius: 5,
                                        offset: const Offset(0, 2)),
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    children: [
                                      // Product Image
                                      Container(
                                        width: 100,
                                        height: 100,
                                        decoration: BoxDecoration(
                                          color: Colors.grey[200],
                                          borderRadius: BorderRadius.circular(10),
                                          image: DecorationImage(
                                            image: AssetImage(product.images[0]),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 12),

                                      // Product Info + Quantity + Size
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text('${product.name} (${item.size})',
                                                style: const TextStyle(
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 14)),
                                            const SizedBox(height: 6),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text('₹ ${product.price}',
                                                    style: const TextStyle(
                                                        fontWeight: FontWeight.w700,
                                                        fontSize: 14,
                                                        color: Colors.deepOrange)),
                                                Row(
                                                  children: [
                                                    IconButton(
                                                      icon: const Icon(Icons.remove,
                                                          size: 18, color: Colors.red),
                                                      onPressed: () {
                                                        if (item.quantity > 1) {
                                                          cart.updateQuantity(
                                                              item, item.quantity - 1);
                                                        }
                                                      },
                                                    ),
                                                    Text('${item.quantity}',
                                                        style: const TextStyle(
                                                            fontWeight: FontWeight.w600,
                                                            fontSize: 14)),
                                                    IconButton(
                                                      icon: const Icon(Icons.add,
                                                          size: 18, color: Colors.blue),
                                                      onPressed: item.quantity < stock
                                                          ? () {
                                                              cart.updateQuantity(
                                                                  item, item.quantity + 1);
                                                            }
                                                          : null,
                                                    ),
                                                  ],
                                                )
                                              ],
                                            ),
                                            if (stock == 0)
                                              const Text(
                                                'Out of Stock',
                                                style: TextStyle(
                                                    color: Colors.red,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 12),
                                              ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                ),

                // Bottom Price + Checkout
                if (cart.items.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.deepOrange.withOpacity(0.8),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 5,
                            offset: const Offset(0, -2)),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Total',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold)),
                            Text('₹ ${cart.totalPrice.toStringAsFixed(2)}',
                                style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white)),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/checkout');
                          },
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              minimumSize: const Size.fromHeight(50)),
                          child: const Text(
                            'Checkout',
                            style: TextStyle(
                                color: Colors.deepOrange,
                                fontSize: 16,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 10)
              ],
            ),
          ),

          // Floating Bottom Nav
          CustomBottomNavbar(
            currentIndex: 2,
            onTap: (index) {
              if (index == 0) Navigator.pushReplacementNamed(context, '/');
              else if (index == 1) Navigator.pushReplacementNamed(context, '/search');
              else if (index == 2) {}
              else if (index == 3) Navigator.pushReplacementNamed(context, '/profile');
            },
          ),
        ],
      ),
    );
  }
}
