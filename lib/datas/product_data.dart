class Product {
  final String name;
  final List<String> images;
  final double price;
  final double rating;
  int quantity;
  final String? description;
  final Map<String, int> sizes; // Size => Stock

  Product({
    required this.name,
    required this.images,
    required this.price,
    required this.rating,
    this.quantity = 1,
    this.description,
    required this.sizes,
  });
}

List<Product> products = [
  Product(
    name: "Nike Air Force",
    images: [
      "assets/images/shoes1.png",
      "assets/images/shoes1.png",
      "assets/images/shoes1.png"
    ],
    rating: 4.8,
    price: 120.0,
    description:
        "Classic Nike Air Force shoes with premium leather and durable sole. Perfect for everyday wear.",
    sizes: {'S': 5, 'M': 3, 'L': 0, 'XL': 2},
  ),
  Product(
    name: "Adidas Sneakers",
    images: ["assets/images/shoes1.png", "assets/images/shoes1.png"],
    rating: 4.5,
    price: 150.0,
    description:
        "Comfortable Adidas sneakers designed for sports and casual use. Lightweight and stylish.",
    sizes: {'S': 2, 'M': 0, 'L': 4, 'XL': 1},
  ),
  Product(
    name: "Puma Runner",
    images: ["assets/images/shoes1.png", "assets/images/shoes1.png"],
    rating: 4.6,
    price: 130.0,
    description:
        "Puma Runner with cushioned sole and breathable design. Ideal for running and gym sessions.",
    sizes: {'S': 3, 'M': 2, 'L': 2, 'XL': 0},
  ),
  Product(
    name: "Reebok Classic",
    images: ["assets/images/shoes1.png", "assets/images/shoes1.png"],
    rating: 4.4,
    price: 140.0,
    description:
        "Reebok Classic shoes offering timeless style and all-day comfort. Suitable for casual outfits.",
    sizes: {'S': 1, 'M': 0, 'L': 3, 'XL': 2},
  ),
  Product(
    name: "Converse All Star",
    images: ["assets/images/shoes1.png", "assets/images/shoes1.png"],
    rating: 4.7,
    price: 110.0,
    description:
        "Iconic Converse All Star sneakers with canvas upper and rubber sole. Perfect for everyday wear.",
    sizes: {'S': 0, 'M': 2, 'L': 3, 'XL': 1},
  ),
];
