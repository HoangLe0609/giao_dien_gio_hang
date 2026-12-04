import 'package:flutter/material.dart';
import '../widgets/product_card.dart';

class ProductCardScreen extends StatelessWidget {
  const ProductCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: SizedBox(
              width: 250,
              child: ProductCard(
                name: 'Tai nghe Bluetooth không dây chống ồn cao cấp',

                currentPrice: '21.990.000 ₫',

                originalPrice: '28.990.000 ₫',

                rating: '4.8',

                reviewCount: '1.2k',

                discount: '-25%',

                onAddToCart: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Đã thêm sản phẩm vào giỏ hàng!',
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}