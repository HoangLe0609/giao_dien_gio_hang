import 'package:flutter/material.dart';
import '../app_theme.dart';

// =====================================================
// MỘT ĐƠN HÀNG
// =====================================================

class RecentOrder {
  final String orderId;
  final String customer;
  final String status;
  final String date;
  final Color statusColor;

  const RecentOrder({
    required this.orderId,
    required this.customer,
    required this.status,
    required this.date,
    required this.statusColor,
  });
}

// =====================================================
// MÀN HÌNH DASHBOARD
// =====================================================

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  // DỮ LIỆU BỐN Ô THỐNG KÊ
  static const List<Map<String, dynamic>> statistics = [
    {
      'title': 'Đơn hàng',
      'value': '128',
      'icon': Icons.shopping_bag_outlined,
    },
    {
      'title': 'Doanh thu',
      'value': '25.8M',
      'icon': Icons.attach_money,
    },
    {
      'title': 'Khách hàng',
      'value': '860',
      'icon': Icons.people_outline,
    },
    {
      'title': 'Sản phẩm',
      'value': '64',
      'icon': Icons.inventory_2_outlined,
    },
  ];

  // DỮ LIỆU ĐƠN HÀNG GẦN ĐÂY
  static const List<RecentOrder> recentOrders = [
    RecentOrder(
      orderId: '#DH-2026-0148',
      customer: 'Nguyễn Văn A',
      status: 'Chờ xác nhận',
      date: '21.990.000 ₫',
      statusColor: Color(0xFFFF9800),
    ),
    RecentOrder(
      orderId: '#DH-2026-0147',
      customer: 'Trần Thị B',
      status: 'Đang xử lý',
      date: '15.990.000 ₫',
      statusColor: Color(0xFF2864D9),
    ),
    RecentOrder(
      orderId: '#DH-2026-0146',
      customer: 'Lê Văn C',
      status: 'Đã giao',
      date: '7.490.000 ₫',
      statusColor: Color(0xFF28A745),
    ),
  ];

  // =================================================
  // MỘT Ô THỐNG KÊ
  // =================================================

  Widget buildStatCard(Map<String, dynamic> item) {
    return Card(
      elevation: 1,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(
          color: AppColors.border,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            CircleAvatar(
              radius: 19,
              backgroundColor:
                  AppColors.primary.withOpacity(0.12),
              child: Icon(
                item['icon'] as IconData,
                color: AppColors.primary,
                size: 21,
              ),
            ),

            const SizedBox(width: 10),

            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['value'] as String,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    item['title'] as String,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =================================================
  // LƯỚI THỐNG KÊ RESPONSIVE
  // =================================================

  Widget buildStatisticsGrid(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // KIỂM TRA CHIỀU RỘNG MÀN HÌNH
        final screenWidth = MediaQuery.of(context).size.width;

        final crossAxisCount =
            screenWidth > 600 ? 4 : 2;

        // TÍNH CHIỀU RỘNG TỪNG Ô
        final itemWidth = (
          constraints.maxWidth -
          (crossAxisCount - 1) * 12
        ) / crossAxisCount;

        final itemHeight = (itemWidth / 1.5)
            .clamp(85.0, 115.0)
            .toDouble();

        return GridView.count(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: itemWidth / itemHeight,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),

          children: statistics.map((item) {
            return buildStatCard(item);
          }).toList(),
        );
      },
    );
  }

  // =================================================
  // TIÊU ĐỀ ĐƠN HÀNG GẦN ĐÂY
  // =================================================

  Widget buildSectionHeader(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Text(
            'Đơn hàng gần đây',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        TextButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Xem tất cả đơn hàng',
                ),
              ),
            );
          },
          child: const Text('Xem tất cả'),
        ),
      ],
    );
  }

  // =================================================
  // MỘT DÒNG ĐƠN HÀNG
  // =================================================

  Widget buildOrderItem(RecentOrder order) {
    return Card(
      elevation: 0,
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: const BorderSide(
          color: AppColors.border,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // ICON ĐƠN HÀNG
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.fieldBackground,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.receipt_long_outlined,
                color: AppColors.textSecondary,
              ),
            ),

            const SizedBox(width: 12),

            // THÔNG TIN ĐƠN HÀNG
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    order.orderId,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    order.customer,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    order.date,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            // NHÃN TRẠNG THÁI
            Flexible(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: order.statusColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  order.status,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: order.statusColor,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =================================================
  // DANH SÁCH ĐƠN HÀNG
  // =================================================

  Widget buildRecentOrders() {
    return Column(
      children: recentOrders.map((order) {
        return buildOrderItem(order);
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tổng quan',
          style: TextStyle(fontSize: 18),
        ),
      ),

      // TOÀN BỘ NỘI DUNG DÙNG MỘT CUSTOMSCROLLVIEW
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.all(
                AppSizes.pagePadding,
              ),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // BỐN Ô THỐNG KÊ
                    buildStatisticsGrid(context),

                    const SizedBox(height: 24),

                    // TIÊU ĐỀ ĐƠN HÀNG
                    buildSectionHeader(context),

                    const SizedBox(height: 10),

                    // DANH SÁCH ĐƠN HÀNG
                    buildRecentOrders(),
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