import 'package:flutter/material.dart';

import '../app_theme.dart';
import 'gd01_login_screen.dart';

// =====================================================
// DỮ LIỆU CÁC TRANG GIỚI THIỆU
// =====================================================

class OnboardingItem {
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  const OnboardingItem({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}

// =====================================================
// MÀN HÌNH ONBOARDING
// =====================================================

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  // PAGE CONTROLLER
  final PageController pageController = PageController();

  // TRANG HIỆN TẠI
  int currentPage = 0;
  double screenDragDistance = 0;

  // DỮ LIỆU BA TRANG
  final List<OnboardingItem> pages = const [
    OnboardingItem(
      title: 'Khám phá sản phẩm',
      description:
          'Khám phá hàng ngàn sản phẩm chất lượng '
          'với nhiều lựa chọn dành cho bạn.',
      icon: Icons.shopping_bag_outlined,
      color: Color(0xFF2864D9),
    ),

    OnboardingItem(
      title: 'Mua sắm dễ dàng',
      description:
          'Trải nghiệm mua sắm thuận tiện, '
          'nhanh chóng và an toàn ngay trên điện thoại.',
      icon: Icons.shopping_cart_outlined,
      color: Color(0xFFFF9800),
    ),

    OnboardingItem(
      title: 'Theo dõi đơn hàng',
      description:
          'Theo dõi tình trạng đơn hàng và cập nhật '
          'thông tin giao hàng mọi lúc, mọi nơi.',
      icon: Icons.local_shipping_outlined,
      color: Color(0xFF28A745),
    ),
  ];

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  // =================================================
  // HOÀN THÀNH ONBOARDING
  // =================================================

  void finishOnboarding() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  // =================================================
  // CHUYỂN SANG TRANG TIẾP THEO
  // =================================================

  void goToNextPage() {
    if (currentPage < pages.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      finishOnboarding();
    }
  }

  // =================================================
  // NÚT BỎ QUA / BẮT ĐẦU
  // =================================================

  Widget buildSkipButton() {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: finishOnboarding,
        child: Text(
          currentPage == pages.length - 1 ? 'Bắt đầu' : 'Bỏ qua',
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
        ),
      ),
    );
  }

  // =================================================
  // HÌNH MINH HỌA CỦA TỪNG TRANG
  // =================================================

  Widget buildIllustration() {
    final item = pages[currentPage];

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 450),
      switchInCurve: Curves.easeIn,
      switchOutCurve: Curves.easeOut,

      transitionBuilder: (child, animation) {
        return FadeTransition(opacity: animation, child: child);
      },

      child: Container(
        key: ValueKey(currentPage),
        width: 230,
        height: 230,
        decoration: BoxDecoration(
          color: item.color.withOpacity(0.10),
          shape: BoxShape.circle,
        ),

        child: Stack(
          alignment: Alignment.center,
          children: [
            // VÒNG TRÒN TRANG TRÍ
            Container(
              width: 175,
              height: 175,
              decoration: BoxDecoration(
                color: item.color.withOpacity(0.10),
                shape: BoxShape.circle,
              ),
            ),

            // BIỂU TƯỢNG MINH HỌA
            Icon(item.icon, size: 90, color: item.color),

            // HÌNH TRANG TRÍ NHỎ
            Positioned(
              top: 30,
              right: 35,
              child: Icon(Icons.star, color: item.color, size: 27),
            ),

            Positioned(
              bottom: 35,
              left: 35,
              child: Icon(
                Icons.circle,
                color: item.color.withOpacity(0.5),
                size: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =================================================
  // NỘI DUNG TỪNG TRANG
  // =================================================

  Widget buildPageContent(int index) {
    final item = pages[index];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            item.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),

          const SizedBox(height: 16),

          Text(
            item.description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 15,
              height: 1.6,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  // =================================================
  // DẤU CHẤM CHỈ TRANG HIỆN TẠI
  // =================================================

  Widget buildPageIndicator() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(pages.length, (index) {
        final isSelected = currentPage == index;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,

          margin: const EdgeInsets.symmetric(horizontal: 4),

          width: isSelected ? 24 : 8,
          height: 8,

          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : AppColors.border,
            borderRadius: BorderRadius.circular(10),
          ),
        );
      }),
    );
  }

  // =================================================
  // NÚT TIẾP TỤC / BẮT ĐẦU
  // =================================================

  Widget buildNextButton() {
    final isLastPage = currentPage == pages.length - 1;

    return FilledButton.icon(
      onPressed: goToNextPage,
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      ),

      icon: Icon(
        isLastPage ? Icons.rocket_launch : Icons.arrow_forward,
        size: 18,
      ),

      label: Text(isLastPage ? 'Bắt đầu' : 'Tiếp tục'),
    );
  }

  // XỬ LÝ VUỐT TOÀN MÀN HÌNH
  void handleScreenSwipe() {
    if (!pageController.hasClients) return;

    if (screenDragDistance < -50 && currentPage < pages.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else if (screenDragDistance > 50 && currentPage > 0) {
      pageController.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }

    screenDragDistance = 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: GestureDetector(
          behavior: HitTestBehavior.translucent,

          // BẮT ĐẦU VUỐT
          onHorizontalDragStart: (_) {
            screenDragDistance = 0;
          },

          // GHI NHẬN KHOẢNG CÁCH VUỐT
          onHorizontalDragUpdate: (details) {
            screenDragDistance += details.delta.dx;
          },

          // KẾT THÚC VUỐT
          onHorizontalDragEnd: (_) {
            handleScreenSwipe();
          },

          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.pagePadding),
                child: Column(
                  children: [
                    buildSkipButton(),

                    const SizedBox(height: 10),

                    Expanded(
                      flex: 5,
                      child: Center(child: buildIllustration()),
                    ),

                    Expanded(
                      flex: 3,
                      child: PageView.builder(
                        controller: pageController,
                        itemCount: pages.length,
                        onPageChanged: (index) {
                          setState(() {
                            currentPage = index;
                          });
                        },
                        itemBuilder: (context, index) {
                          return buildPageContent(index);
                        },
                      ),
                    ),

                    const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [buildPageIndicator(), buildNextButton()],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
