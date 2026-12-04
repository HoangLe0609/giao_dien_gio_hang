import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../widgets/product_card.dart';
import '../widgets/empty_state.dart';
import 'gd07_product_detail_screen.dart';
import 'gd08_cart_screen.dart';
import 'gd12_chat_screen.dart';

// =====================================================
// DỮ LIỆU SẢN PHẨM
// =====================================================

class Product {
  final String name;
  final String category;
  final String currentPrice;
  final String originalPrice;
  final String rating;
  final String reviewCount;
  final String discount;

  const Product({
    required this.name,
    required this.category,
    required this.currentPrice,
    required this.originalPrice,
    required this.rating,
    required this.reviewCount,
    required this.discount,
  });
}

// =====================================================
// MÀN HÌNH DANH SÁCH SẢN PHẨM
// =====================================================

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  // DANH SÁCH DANH MỤC
  final List<String> categories = [
    'Tất cả',
    'Điện thoại',
    'Laptop',
    'Phụ kiện',
  ];

  String selectedCategory = 'Tất cả';

  // TÌM KIẾM
  final searchController = TextEditingController();
  final searchFocusNode = FocusNode();

  // SỐ LƯỢNG SẢN PHẨM TRONG GIỎ (DỮ LIỆU MINH HỌA)
  int cartCount = 3;

  // DỮ LIỆU SẢN PHẨM MẪU
  final List<Product> products = const [
    Product(
      name: 'iPhone 15 Pro Max 256GB',
      category: 'Điện thoại',
      currentPrice: '21.990.000 đ',
      originalPrice: '28.990.000 đ',
      rating: '4.8',
      reviewCount: '1.2k',
      discount: '-25%',
    ),

    Product(
      name: 'Samsung Galaxy S24 Ultra',
      category: 'Điện thoại',
      currentPrice: '22.990.000 đ',
      originalPrice: '27.990.000 đ',
      rating: '4.9',
      reviewCount: '980',
      discount: '-18%',
    ),

    Product(
      name: 'Xiaomi Redmi Note 13 Pro',
      category: 'Điện thoại',
      currentPrice: '7.490.000 đ',
      originalPrice: '9.490.000 đ',
      rating: '4.7',
      reviewCount: '650',
      discount: '-21%',
    ),

    Product(
      name: 'MacBook Air M3 13 inch',
      category: 'Laptop',
      currentPrice: '24.990.000 đ',
      originalPrice: '29.990.000 đ',
      rating: '4.9',
      reviewCount: '820',
      discount: '-17%',
    ),

    Product(
      name: 'Laptop Dell Inspiron 15',
      category: 'Laptop',
      currentPrice: '15.990.000 đ',
      originalPrice: '19.990.000 đ',
      rating: '4.6',
      reviewCount: '420',
      discount: '-20%',
    ),

    Product(
      name: 'ASUS Vivobook 15',
      category: 'Laptop',
      currentPrice: '13.990.000 đ',
      originalPrice: '16.990.000 đ',
      rating: '4.7',
      reviewCount: '530',
      discount: '-18%',
    ),

    Product(
      name: 'Tai nghe Bluetooth không dây',
      category: 'Phụ kiện',
      currentPrice: '990.000 đ',
      originalPrice: '1.490.000 đ',
      rating: '4.8',
      reviewCount: '1.5k',
      discount: '-34%',
    ),

    Product(
      name: 'Chuột không dây Logitech',
      category: 'Phụ kiện',
      currentPrice: '450.000 đ',
      originalPrice: '650.000 đ',
      rating: '4.7',
      reviewCount: '720',
      discount: '-30%',
    ),
  ];

  @override
  void dispose() {
    searchController.dispose();
    searchFocusNode.dispose();
    super.dispose();
  }

  // LỌC THEO DANH MỤC VÀ TỪ KHÓA
  List<Product> get filteredProducts {
    return products.where((product) {
      final matchesCategory =
          selectedCategory == 'Tất cả' || product.category == selectedCategory;

      final keyword = searchController.text.trim().toLowerCase();

      final matchesSearch = product.name.toLowerCase().contains(keyword);

      return matchesCategory && matchesSearch;
    }).toList();
  }

  // THANH TÌM KIẾM
  Widget buildSearchField() {
    return Padding(
      padding: const EdgeInsets.all(AppSizes.gapSmall),
      child: TextField(
        controller: searchController,
        focusNode: searchFocusNode,
        onChanged: (value) {
          setState(() {});
        },
        decoration: InputDecoration(
          hintText: 'Tìm sản phẩm...',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: searchController.text.isNotEmpty
              ? IconButton(
                  onPressed: () {
                    searchController.clear();
                    setState(() {});
                  },
                  icon: const Icon(Icons.close),
                )
              : null,
          filled: true,
          fillColor: AppColors.fieldBackground,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: const BorderSide(color: AppColors.primary),
          ),
        ),
      ),
    );
  }

  // HÀNG CHIP DANH MỤC
  Widget buildCategoryFilters() {
    return SizedBox(
      height: 50,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSizes.gapSmall),
        child: Row(
          children: categories.map((category) {
            final isSelected = selectedCategory == category;

            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilterChip(
                label: Text(category),
                selected: isSelected,
                showCheckmark: false,
                selectedColor: AppColors.primary,
                backgroundColor: AppColors.fieldBackground,
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : AppColors.textPrimary,
                  fontSize: 13,
                ),
                onSelected: (selected) {
                  setState(() {
                    selectedCategory = category;
                  });
                },
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  // LƯỚI SẢN PHẨM
  Widget buildProductGrid() {
    return Expanded(
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (filteredProducts.isEmpty) {
            return EmptyState(
              icon: Icons.search_off,
              title: 'Không tìm thấy sản phẩm',
              description:
                  'Hãy thử từ khóa khác hoặc xóa bộ lọc '
                  'để tìm kiếm sản phẩm.',
              buttonText: 'Xóa bộ lọc',
              onPressed: () {
                searchController.clear();
                searchFocusNode.unfocus();

                setState(() {
                  selectedCategory = 'Tất cả';
                });
              },
            );
          }

          // ĐIỀU CHỈNH CHIỀU CAO ẢNH THEO ĐỘ RỘNG Ô
          final itemWidth = (constraints.maxWidth - 12) / 2;

          final double imageHeight = (itemWidth * 0.85)
              .clamp(125.0, 180.0)
              .toDouble();

          final double itemHeight = imageHeight + 195;

          return GridView.builder(
            padding: const EdgeInsets.all(AppSizes.gapSmall),
            itemCount: filteredProducts.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              mainAxisExtent: itemHeight,
            ),
            itemBuilder: (context, index) {
              final product = filteredProducts[index];

              return ProductCard(
                name: product.name,
                currentPrice: product.currentPrice,
                originalPrice: product.originalPrice,
                rating: product.rating,
                reviewCount: product.reviewCount,
                discount: product.discount,
                imageHeight: imageHeight,

                // Nhấn vào sản phẩm để mở màn hình chi tiết
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProductDetailScreen(),
                    ),
                  );
                },

                // Giữ nguyên chức năng thêm vào giỏ hàng
                onAddToCart: () {
                  setState(() {
                    cartCount++;
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Đã thêm sản phẩm vào giỏ hàng!'),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // THANH TIÊU ĐỀ
      appBar: AppBar(
        title: const Text('ShopEasy', style: TextStyle(fontSize: 18)),
        actions: [
          IconButton(
            onPressed: () {
              searchFocusNode.requestFocus();
            },
            icon: const Icon(Icons.search),
          ),

          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CartScreen()),
              );
            },
            icon: Badge.count(
              count: cartCount,
              child: const Icon(Icons.shopping_cart_outlined),
            ),
          ),

          const SizedBox(width: 8),
        ],
      ),

      // NỘI DUNG CHÍNH
      body: SafeArea(
        child: Column(
          children: [
            buildSearchField(),

            buildCategoryFilters(),

            buildProductGrid(),
          ],
        ),
      ),

      // BONG BÓNG TRÒ CHUYỆN NỔI
      floatingActionButton: Stack(
        clipBehavior: Clip.none,
        children: [
          FloatingActionButton(
            heroTag: 'product-list-chat',
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            elevation: 5,
            tooltip: 'Trò chuyện với ShopEasy',

            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ChatScreen()),
              );
            },

            child: const Icon(Icons.chat_bubble, size: 26),
          ),

          // CHẤM XANH BÁO ĐANG HOẠT ĐỘNG
          Positioned(
            top: 2,
            right: 2,
            child: Container(
              width: 13,
              height: 13,
              decoration: BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
          ),
        ],
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
