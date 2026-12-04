import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../widgets/empty_state.dart';
import 'gd06_product_list_screen.dart';

// =====================================================
// DỮ LIỆU SẢN PHẨM TRONG GIỎ
// =====================================================

class CartItem {
  final String id;
  final String name;
  final int price;
  final IconData icon;
  int quantity;

  CartItem({
    required this.id,
    required this.name,
    required this.price,
    required this.icon,
    this.quantity = 1,
  });
}

// =====================================================
// MÀN HÌNH GIỎ HÀNG
// =====================================================

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  // PHÍ VẬN CHUYỂN MINH HỌA
  static const int shippingFee = 30000;
  static const int freeShippingLimit = 500000;

  // DANH SÁCH SẢN PHẨM MẪU
  final List<CartItem> cartItems = [
    CartItem(
      id: '1',
      name: 'iPhone 15 Pro Max 256GB',
      price: 21990000,
      icon: Icons.phone_iphone,
    ),

    CartItem(
      id: '2',
      name: 'Samsung Galaxy S24 Ultra',
      price: 21990000,
      icon: Icons.smartphone,
    ),

    CartItem(
      id: '3',
      name: 'MacBook Air M3 13 inch',
      price: 21990000,
      icon: Icons.laptop,
    ),
  ];

  // TỔNG SỐ LƯỢNG SẢN PHẨM
  int get totalQuantity {
    return cartItems.fold(0, (total, item) => total + item.quantity);
  }

  // TÍNH TẠM TÍNH
  int get subtotal {
    return cartItems.fold(
      0,
      (total, item) => total + item.price * item.quantity,
    );
  }

  // TÍNH PHÍ VẬN CHUYỂN
  int get deliveryCost {
    if (subtotal == 0 || subtotal >= freeShippingLimit) {
      return 0;
    }

    return shippingFee;
  }

  // TỔNG THANH TOÁN
  int get totalPayment {
    return subtotal + deliveryCost;
  }

  // ĐỊNH DẠNG TIỀN
  String formatCurrency(int amount) {
    final value = amount.toString();
    final buffer = StringBuffer();

    for (int i = 0; i < value.length; i++) {
      if (i > 0 && (value.length - i) % 3 == 0) {
        buffer.write('.');
      }

      buffer.write(value[i]);
    }

    return '${buffer.toString()} ₫';
  }

  // XÓA SẢN PHẨM VÀ CHO PHÉP HOÀN TÁC
  void removeItem(CartItem item) {
    final index = cartItems.indexOf(item);

    if (index == -1) return;

    setState(() {
      cartItems.removeAt(index);
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${item.name} đã được xóa'),
          duration: const Duration(seconds: 3),
          action: SnackBarAction(
            label: 'Hoàn tác',
            onPressed: () {
              if (!mounted) return;

              setState(() {
                cartItems.insert(index.clamp(0, cartItems.length), item);
              });
            },
          ),
        ),
      );
  }

  // TĂNG SỐ LƯỢNG
  void increaseQuantity(CartItem item) {
    setState(() {
      item.quantity++;
    });
  }

  // GIẢM SỐ LƯỢNG
  void decreaseQuantity(CartItem item) {
    if (item.quantity == 1) {
      removeItem(item);
      return;
    }

    setState(() {
      item.quantity--;
    });
  }

  // BỘ CHỌN SỐ LƯỢNG
  Widget buildQuantitySelector(CartItem item) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.fieldBackground,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: () {
              decreaseQuantity(item);
            },
            icon: const Icon(Icons.remove, size: 16),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints.tightFor(width: 30, height: 30),
          ),

          Text(
            '${item.quantity}',
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
          ),

          IconButton(
            onPressed: () {
              increaseQuantity(item);
            },
            icon: const Icon(Icons.add, size: 16),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints.tightFor(width: 30, height: 30),
          ),
        ],
      ),
    );
  }

  // MỘT DÒNG SẢN PHẨM
  Widget buildCartItem(CartItem item) {
    return Dismissible(
      key: ValueKey(item.id),
      direction: DismissDirection.endToStart,

      // NỀN ĐỎ KHI VUỐT XÓA
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        decoration: BoxDecoration(
          color: AppColors.danger,
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Icon(Icons.delete_outline, color: Colors.white, size: 30),
      ),

      onDismissed: (direction) {
        removeItem(item);
      },

      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            // ẢNH SẢN PHẨM MINH HỌA
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: AppColors.fieldBackground,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(item.icon, size: 35, color: AppColors.textSecondary),
            ),

            const SizedBox(width: 12),

            // THÔNG TIN VÀ SỐ LƯỢNG
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          formatCurrency(item.price),
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ),

                      buildQuantitySelector(item),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // DANH SÁCH SẢN PHẨM
  Widget buildCartList() {
    return Expanded(
      child: ListView.builder(
        itemCount: cartItems.length,

        itemBuilder: (context, index) {
          final item = cartItems[index];

          return Column(
            children: [
              buildCartItem(item),

              if (index != cartItems.length - 1)
                const Divider(height: 1, indent: 16, endIndent: 16),
            ],
          );
        },
      ),
    );
  }

  // MỘT DÒNG TÍNH TIỀN
  Widget buildSummaryRow({
    required String title,
    required String value,
    bool isTotal = false,
    Color? valueColor,
  }) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: isTotal ? 15 : 13,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
          ),
        ),

        const Spacer(),

        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 15 : 13,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            color: valueColor,
          ),
        ),
      ],
    );
  }

  // BẢNG TÍNH TIỀN
  Widget buildOrderSummary() {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 8, 12, 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.fieldBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          buildSummaryRow(title: 'Tạm tính', value: formatCurrency(subtotal)),

          const SizedBox(height: 10),

          buildSummaryRow(
            title: 'Phí vận chuyển',
            value: deliveryCost == 0
                ? 'Miễn phí'
                : formatCurrency(deliveryCost),
            valueColor: deliveryCost == 0 ? AppColors.success : null,
          ),

          const Divider(height: 22),

          buildSummaryRow(
            title: 'Tổng cộng',
            value: formatCurrency(totalPayment),
            isTotal: true,
            valueColor: AppColors.primary,
          ),
        ],
      ),
    );
  }

  // NÚT THANH TOÁN
  Widget buildCheckoutButton() {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          width: double.infinity,
          height: 50,
          child: FilledButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Chức năng thanh toán sẽ được bổ sung sau'),
                ),
              );
            },
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
            child: const Text(
              'Thanh toán',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }

  // MÀN HÌNH KHI GIỎ HÀNG TRỐNG
  Widget buildEmptyCart() {
    return EmptyState(
      icon: Icons.shopping_cart_outlined,
      title: 'Giỏ hàng đang trống',
      description:
          'Bạn chưa có sản phẩm nào trong giỏ hàng. '
          'Hãy khám phá và chọn sản phẩm yêu thích nhé!',
      buttonText: 'Tiếp tục mua sắm',
      onPressed: () {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const ProductListScreen()),
          (route) => false,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEmpty = cartItems.isEmpty;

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
                MaterialPageRoute(builder: (_) => const ProductListScreen()),
              );
            }
          },
        ),

        title: Text('Giỏ hàng ($totalQuantity)'),
      ),

      body: SafeArea(
        child: isEmpty
            ? buildEmptyCart()
            : Column(children: [buildCartList(), buildOrderSummary()]),
      ),

      bottomNavigationBar: isEmpty ? null : buildCheckoutButton(),
    );
  }
}
