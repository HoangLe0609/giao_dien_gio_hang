import 'package:flutter/material.dart';

import '../app_theme.dart';

import 'package:flutter/gestures.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  // PAGE CONTROLLER VÀ TRẠNG THÁI
  final PageController pageController = PageController();

  int currentImageIndex = 0;
  bool isFavorite = false;
  bool isDescriptionExpanded = false;

  // CÁC ẢNH MINH HỌA
  final List<IconData> productImages = [
    Icons.headphones,
    Icons.headphones_outlined,
    Icons.bluetooth,
  ];

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  // NÚT TRÒN TRÊN ẢNH
  Widget buildCircleButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: 38,
      height: 38,
      decoration: const BoxDecoration(
        color: Color.fromRGBO(255, 255, 255, 230),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        padding: EdgeInsets.zero,
        onPressed: onPressed,
        icon: Icon(icon, size: 20, color: AppColors.textPrimary),
      ),
    );
  }

  // MỘT ẢNH TRONG DANH SÁCH
  Widget buildGalleryItem(int index) {
    return Container(
      color: AppColors.fieldBackground,
      child: Center(
        child: Icon(
          productImages[index],
          size: 110,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }

  // DẤU CHẤM CHỈ VỊ TRÍ ẢNH
  Widget buildImageIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(productImages.length, (index) {
        final isSelected = currentImageIndex == index;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 5),
          width: 9,
          height: 9,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.grey.shade600,
            shape: BoxShape.circle,
          ),
        );
      }),
    );
  }

  // KHU VỰC ẢNH SẢN PHẨM
  Widget buildGallery(double expandedHeight) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final progress =
            ((constraints.maxHeight - kToolbarHeight) /
                    (expandedHeight - kToolbarHeight))
                .clamp(0.0, 1.0)
                .toDouble();

        return Stack(
          fit: StackFit.expand,
          children: [
            // ẢNH VUỐT NGANG
            ScrollConfiguration(
              behavior: const MaterialScrollBehavior().copyWith(
                dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse},
              ),
              child: PageView.builder(
                controller: pageController,
                scrollDirection: Axis.horizontal,
                physics: const PageScrollPhysics(),
                itemCount: productImages.length,

                onPageChanged: (index) {
                  setState(() {
                    currentImageIndex = index;
                  });
                },

                itemBuilder: (context, index) {
                  return buildGalleryItem(index);
                },
              ),
            ),

            // LỚP PHỦ GIÚP TÊN SẢN PHẨM DỄ NHÌN
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 100,
              child: IgnorePointer(
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black54],
                    ),
                  ),
                ),
              ),
            ),

            // DẤU CHẤM CHỈ VỊ TRÍ ẢNH
            Positioned(
              bottom: 55,
              left: 0,
              right: 0,
              child: IgnorePointer(
                child: Opacity(opacity: progress, child: buildImageIndicator()),
              ),
            ),
          ],
        );
      },
    );
  }

  // THANH ĐÁNH GIÁ
  Widget buildRating() {
    return Row(
      children: [
        ...List.generate(
          5,
          (index) => const Icon(Icons.star, color: AppColors.warning, size: 19),
        ),

        const SizedBox(width: 8),

        const Text(
          '4.8 · 1.2k đánh giá',
          style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
        ),
      ],
    );
  }

  // GIÁ SẢN PHẨM VÀ GIẢM GIÁ
  Widget buildPrice() {
    return Row(
      children: [
        const Text(
          '21.990.000 ₫',
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),

        const Spacer(),

        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.warning,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            '-25%',
            style: TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  // MÔ TẢ SẢN PHẨM
  Widget buildDescription() {
    const description =
        'Tai nghe Bluetooth không dây với công nghệ chống ồn '
        'chủ động, mang đến trải nghiệm âm thanh chất lượng cao. '
        'Thiết kế nhỏ gọn, hiện đại và thoải mái khi sử dụng. '
        'Thời lượng pin dài, kết nối ổn định và tương thích '
        'với nhiều thiết bị. Phù hợp cho học tập, làm việc '
        'và giải trí hằng ngày.';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Mô tả',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 10),

        Text(
          description,
          maxLines: isDescriptionExpanded ? null : 3,
          overflow: isDescriptionExpanded
              ? TextOverflow.visible
              : TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 14,
            height: 1.6,
            color: AppColors.textSecondary,
          ),
        ),

        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {
              setState(() {
                isDescriptionExpanded = !isDescriptionExpanded;
              });
            },
            child: Text(isDescriptionExpanded ? 'Thu gọn' : 'Xem thêm'),
          ),
        ),
      ],
    );
  }

  // NỘI DUNG CHI TIẾT SẢN PHẨM
  Widget buildProductInfo() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Tai nghe Bluetooth chống ồn cao cấp',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 14),

          buildRating(),

          const SizedBox(height: 18),

          buildPrice(),

          const SizedBox(height: 24),

          const Divider(),

          const SizedBox(height: 16),

          buildDescription(),
        ],
      ),
    );
  }

  // THANH HÀNH ĐỘNG CỐ ĐỊNH

  Widget buildBottomActions() {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // THÊM VÀO GIỎ
            Expanded(
              child: SizedBox(
                height: 48,
                child: OutlinedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Đã thêm sản phẩm vào giỏ hàng!'),
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.primary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Thêm vào giỏ'),
                ),
              ),
            ),

            const SizedBox(width: 12),

            // MUA NGAY
            Expanded(
              child: SizedBox(
                height: 48,
                child: FilledButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Bạn đã chọn Mua ngay!')),
                    );
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.warning,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Mua ngay'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const double expandedHeight = 320;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // THANH ẢNH THU PHÓNG KHI CUỘN
          SliverAppBar(
            pinned: true,
            expandedHeight: expandedHeight,
            backgroundColor: AppColors.darkBlue,
            automaticallyImplyLeading: false,
            leadingWidth: 56,

            // NÚT QUAY LẠI
            leading: Padding(
              padding: const EdgeInsets.only(left: 12),
              child: buildCircleButton(
                icon: Icons.arrow_back,
                onPressed: () {
                  Navigator.maybePop(context);
                },
              ),
            ),

            // NÚT YÊU THÍCH
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: buildCircleButton(
                  icon: isFavorite ? Icons.favorite : Icons.favorite_border,
                  onPressed: () {
                    setState(() {
                      isFavorite = !isFavorite;
                    });
                  },
                ),
              ),
            ],

            // KHU VỰC ẢNH VÀ TIÊU ĐỀ
            flexibleSpace: FlexibleSpaceBar(
              collapseMode: CollapseMode.parallax,

              // TÊN SẢN PHẨM HIỆN KHI THU NHỎ
              title: Builder(
                builder: (context) {
                  // LẤY THÔNG TIN ĐỘ CAO SLIVERAPPBAR
                  final settings = context
                      .dependOnInheritedWidgetOfExactType<
                        FlexibleSpaceBarSettings
                      >();

                  // TÍNH ĐỘ MỜ CỦA TIÊU ĐỀ
                  double opacity = 0.0;

                  if (settings != null) {
                    final range = settings.maxExtent - settings.minExtent;

                    if (range > 0) {
                      opacity =
                          ((settings.maxExtent - settings.currentExtent) /
                                  range)
                              .clamp(0.0, 1.0)
                              .toDouble();
                    }
                  }

                  return Opacity(
                    opacity: opacity,
                    child: const Text(
                      'Tai nghe Bluetooth chống ồn cao cấp',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                },
              ),

              titlePadding: const EdgeInsetsDirectional.only(
                start: 72,
                end: 64,
                bottom: 16,
              ),

              // ẢNH SẢN PHẨM
              background: buildGallery(expandedHeight),
            ),
          ),

          // THÔNG TIN SẢN PHẨM
          SliverToBoxAdapter(child: buildProductInfo()),
        ],
      ),

      // HAI NÚT CỐ ĐỊNH Ở ĐÁY
      bottomNavigationBar: buildBottomActions(),
    );
  }
}
