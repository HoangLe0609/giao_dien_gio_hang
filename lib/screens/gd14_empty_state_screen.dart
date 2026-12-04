import 'package:flutter/material.dart';

import 'gd06_product_list_screen.dart';
import '../widgets/empty_state.dart';

class EmptyStateScreen extends StatelessWidget {
  const EmptyStateScreen({super.key});

  // CHUYỂN ĐẾN DANH SÁCH SẢN PHẨM
  void goToShopping(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ProductListScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => const ProductListScreen(),
                ),
              );
            }
          },
        ),
        title: const Text(
          'Đơn hàng của tôi',
          style: TextStyle(fontSize: 18),
        ),
      ),

      body: SafeArea(
        child: EmptyState(
          icon: Icons.shopping_bag_outlined,
          title: 'Bạn chưa có đơn hàng nào',
          description:
              'Những đơn hàng bạn đặt sẽ xuất hiện tại đây. '
              'Hãy khám phá sản phẩm và mua sắm ngay nhé!',
          buttonText: 'Mua sắm ngay',
          onPressed: () {
            goToShopping(context);
          },
        ),
      ),
    );
  }
}