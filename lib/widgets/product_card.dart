import 'package:flutter/material.dart';

import '../app_theme.dart';

class ProductCard extends StatefulWidget {
  final String name;
  final String currentPrice;
  final String originalPrice;
  final String rating;
  final String reviewCount;
  final String discount;
  final ImageProvider? image;
  final VoidCallback? onTap;
  final VoidCallback? onAddToCart;
  final double imageHeight;

  const ProductCard({
    super.key,
    required this.name,
    required this.currentPrice,
    required this.originalPrice,
    this.rating = '4.8',
    this.reviewCount = '1.2k',
    this.discount = '-25%',
    this.image,
    this.onTap,
    this.onAddToCart,
    this.imageHeight = 180,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool isFavorite = false;

  // ẢNH SẢN PHẨM VÀ CÁC NÚT TRÊN ẢNH
  Widget buildProductImage() {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
      child: SizedBox(
        height: widget.imageHeight,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // ẢNH SẢN PHẨM
            if (widget.image != null)
              Image(image: widget.image!, fit: BoxFit.cover)
            else
              Container(
                color: AppColors.fieldBackground,
                child: const Icon(
                  Icons.shopping_bag_outlined,
                  color: AppColors.border,
                  size: 65,
                ),
              ),

            // NHÃN GIẢM GIÁ
            Positioned(
              top: 12,
              left: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: AppColors.warning,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  widget.discount,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            // NÚT YÊU THÍCH
            Positioned(
              top: 6,
              right: 6,
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  onPressed: () {
                    setState(() {
                      isFavorite = !isFavorite;
                    });
                  },
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: isFavorite ? Colors.red : AppColors.textSecondary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // TÊN SẢN PHẨM
  Widget buildProductName() {
    return SizedBox(
      height: 42,
      child: Align(
        alignment: Alignment.topLeft,
        child: Text(
          widget.name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 15,
            height: 1.2,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  // HÀNG ĐÁNH GIÁ
  Widget buildRating() {
    return Row(
      children: [
        ...List.generate(
          5,
          (index) => const Icon(Icons.star, size: 15, color: AppColors.warning),
        ),

        const SizedBox(width: 6),

        Text(widget.rating, style: const TextStyle(fontSize: 11)),

        const SizedBox(width: 4),

        Text(
          '(${widget.reviewCount})',
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 11),
        ),
      ],
    );
  }

  // GIÁ SẢN PHẨM
  Widget buildPrice() {
    return Row(
      children: [
        Flexible(
          child: Text(
            widget.currentPrice,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.warning,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        const SizedBox(width: 8),

        Flexible(
          child: Text(
            widget.originalPrice,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 11,
              decoration: TextDecoration.lineThrough,
            ),
          ),
        ),
      ],
    );
  }

  // NÚT THÊM VÀO GIỎ
  Widget buildAddToCartButton() {
    return SizedBox(
      width: double.infinity,
      height: 42,
      child: FilledButton(
        onPressed: widget.onAddToCart,
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: const Text('Thêm vào giỏ'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Card(
        clipBehavior: Clip.antiAlias,
        elevation: 2,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            buildProductImage(),

            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  buildProductName(),

                  const SizedBox(height: 10),

                  buildRating(),

                  const SizedBox(height: 10),

                  buildPrice(),

                  const SizedBox(height: 12),

                  buildAddToCartButton(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
