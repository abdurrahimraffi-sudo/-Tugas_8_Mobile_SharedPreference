import 'package:flutter/material.dart';

import '../models/food.dart';
import '../routes/app_routes.dart';
import '../services/cart_service.dart';
import '../utils/formatter.dart';
import 'food_image.dart';

class FoodCard extends StatelessWidget {
  final Food food;
  const FoodCard({super.key, required this.food});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Material(
      color: Colors.white,
      elevation: 3,
      shadowColor: Colors.black26,
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () async {
          // Navigasi ke detail, kirim data lewat arguments
          final qty = await Navigator.pushNamed(
            context,
            AppRoutes.detail,
            arguments: food,
          );
          // Terima data balik dari halaman detail -> masukkan ke keranjang
          if (qty != null && context.mounted) {
            CartService.add(food, qty as int);
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  behavior: SnackBarBehavior.floating,
                  content: Text('$qty x ${food.name} ditambahkan ke keranjang'),
                  action: SnackBarAction(
                    label: 'Lihat',
                    onPressed: () =>
                        Navigator.pushNamed(context, AppRoutes.cart),
                  ),
                ),
              );
          }
        },
        child: Row(
          children: [
            Hero(
              tag: food.name,
              child: SizedBox(
                width: 120,
                height: 120,
                child: foodImage(food.image, height: 120),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      food.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 17, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      food.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          fontSize: 13, color: Colors.grey.shade600),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: scheme.primaryContainer,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        rupiah(food.price),
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: scheme.onPrimaryContainer,
                        ),
                      ),
                    ),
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
