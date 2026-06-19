import 'package:flutter/material.dart';

class CartSummary extends StatelessWidget {
  const CartSummary({
    super.key,
    required this.itemCount,
    required this.totalPrice,
    required this.onClearCart,
  });

  final int itemCount;
  final double totalPrice;
  final VoidCallback onClearCart;

  @override
  Widget build(BuildContext context) {
    final bool isCartEmpty = itemCount == 0;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      color: Theme.of(context).colorScheme.primaryContainer,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sepet Ozeti',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text('$itemCount urun - ${totalPrice.toStringAsFixed(2)} TL'),
              ],
            ),
          ),
          TextButton(
            onPressed: isCartEmpty ? null : onClearCart,
            child: const Text('Temizle'),
          ),
        ],
      ),
    );
  }
}
