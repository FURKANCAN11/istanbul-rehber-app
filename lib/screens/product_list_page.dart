import 'package:flutter/material.dart';

import '../data/sample_products.dart';
import '../models/product.dart';
import '../widgets/cart_summary.dart';
import '../widgets/product_card.dart';

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  final List<Product> cartItems = [];

  double get totalPrice {
    double total = 0;

    for (final product in cartItems) {
      total += product.price;
    }

    return total;
  }

  void addToCart(Product product) {
    setState(() {
      cartItems.add(product);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} sepete eklendi'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void clearCart() {
    setState(() {
      cartItems.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Urunler'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(child: Text('Sepet: ${cartItems.length}')),
          ),
        ],
      ),
      body: Column(
        children: [
          CartSummary(
            itemCount: cartItems.length,
            totalPrice: totalPrice,
            onClearCart: clearCart,
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: sampleProducts.length,
              itemBuilder: (context, index) {
                final product = sampleProducts[index];

                return ProductCard(
                  product: product,
                  onAddToCart: () => addToCart(product),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
