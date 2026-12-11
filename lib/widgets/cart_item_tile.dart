import 'package:flutter/material.dart';

import '../models/cart_item.dart';
import '../utils/formatter.dart';
import 'food_image.dart';

class CartItemTile extends StatelessWidget {
  final CartItem item;
  final VoidCallback onHapus;

  const CartItemTile({super.key, required this.item, required this.onHapus});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Material(
      color: Colors.white,
      elevation: 2,
      shadowColor: Colors.black26,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          SizedBox(
            width: 96,
            height: 96,
            child: foodImage(item.food.image, height: 96),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.food.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${item.qty} x ${rupiah(item.food.price)}',
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    rupiah(item.subtotal),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: scheme.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // ===== TOMBOL HAPUS =====
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: TextButton.icon(
              style: TextButton.styleFrom(
                foregroundColor: Colors.red.shade700,
              ),
              onPressed: onHapus,
              icon: const Icon(Icons.delete_outline),
              label: const Text('Hapus'),
            ),
          ),
        ],
      ),
    );
  }
}
