import 'package:flutter/material.dart';

import '../models/product.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.onAddToCart,
  });

  final Product product;
  final VoidCallback onAddToCart;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(product.name, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(product.description),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${product.price.toStringAsFixed(2)} TL',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                FilledButton(
                  onPressed: onAddToCart,
                  child: const Text('Sepete Ekle'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
