import 'package:flutter/material.dart';
import '../app_theme.dart';

// =====================================================
// DỮ LIỆU THÔNG BÁO
// =====================================================

class NotificationItem {
  final String title;
  final String message;
  final String time;
  final IconData icon;
  final bool isToday;

  bool isRead;

  NotificationItem({
    required this.title,
    required this.message,
    required this.time,
    required this.icon,
    required this.isToday,
    this.isRead = false,
  });
}

// =====================================================
// MÀN HÌNH THÔNG BÁO
// =====================================================

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState
    extends State<NotificationsScreen> {

  // DANH SÁCH THÔNG BÁO MẪU
  final List<NotificationItem> notifications = [
    NotificationItem(
      title: 'Đơn hàng đã được xác nhận',
      message: 'Đơn hàng #DH001 đang được chuẩn bị.',
      time: '2 giờ trước',
      icon: Icons.shopping_bag_outlined,
      isToday: true,
    ),

    NotificationItem(
      title: 'Khuyến mãi đặc biệt',
      message: 'Bạn nhận được ưu đãi giảm giá 25%.',
      time: '5 giờ trước',
      icon: Icons.local_offer_outlined,
      isToday: true,
    ),

    NotificationItem(
      title: 'Thanh toán thành công',
      message: 'Giao dịch của bạn đã hoàn tất.',
      time: '1 ngày trước',
      icon: Icons.payment_outlined,
      isToday: false,
      isRead: true,
    ),

    NotificationItem(
      title: 'Đơn hàng đang giao',
      message: 'Đơn hàng của bạn đang trên đường giao.',
      time: '2 ngày trước',
      icon: Icons.local_shipping_outlined,
      isToday: false,
      isRead: true,
    ),

    NotificationItem(
      title: 'Chào mừng bạn đến với ShopEasy',
      message: 'Cảm ơn bạn đã sử dụng ứng dụng.',
      time: '3 ngày trước',
      icon: Icons.notifications_outlined,
      isToday: false,
      isRead: true,
    ),
  ];

  // LỌC THÔNG BÁO HÔM NAY
  List<NotificationItem> get todayNotifications {
    return notifications
        .where((item) => item.isToday)
        .toList();
  }

  // LỌC THÔNG BÁO TRƯỚC ĐÓ
  List<NotificationItem> get previousNotifications {
    return notifications
        .where((item) => !item.isToday)
        .toList();
  }

  // ĐẾM THÔNG BÁO CHƯA ĐỌC
  int get unreadCount {
    return notifications
        .where((item) => !item.isRead)
        .length;
  }

  // TIÊU ĐỀ NHÓM
  Widget buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 8),
      child: Text(
        title,
        style: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // MỘT THÔNG BÁO
  Widget buildNotificationTile(NotificationItem item) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 5,
      ),

      // ICON THÔNG BÁO
      leading: CircleAvatar(
        radius: 22,
        backgroundColor: item.isRead
            ? AppColors.fieldBackground
            : AppColors.primary.withOpacity(0.12),
        child: Icon(
          item.icon,
          color: item.isRead
              ? AppColors.textSecondary
              : AppColors.primary,
          size: 23,
        ),
      ),

      // NỘI DUNG
      title: Text(
        item.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 14,
          fontWeight: item.isRead
              ? FontWeight.normal
              : FontWeight.bold,
        ),
      ),

      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 4),

          Text(
            item.message,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            item.time,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),

      // CHẤM CAM NẾU CHƯA ĐỌC
      trailing: item.isRead
          ? const SizedBox(width: 10)
          : Container(
              width: 9,
              height: 9,
              decoration: const BoxDecoration(
                color: AppColors.warning,
                shape: BoxShape.circle,
              ),
            ),

      // CHẠM ĐỂ ĐÁNH DẤU ĐÃ ĐỌC
      onTap: () {
        if (!item.isRead) {
          setState(() {
            item.isRead = true;
          });
        }
      },
    );
  }

  // ĐÁNH DẤU TẤT CẢ ĐÃ ĐỌC
  void markAllAsRead() {
    setState(() {
      for (var item in notifications) {
        item.isRead = true;
      }
    });
  }

  // LÀM MỚI DANH SÁCH
  Future<void> refreshNotifications() async {
    await Future.delayed(
      const Duration(milliseconds: 800),
    );

    if (!mounted) return;

    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Đã làm mới danh sách thông báo'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  // DANH SÁCH THÔNG BÁO
  Widget buildNotificationList() {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        // NHÓM HÔM NAY
        if (todayNotifications.isNotEmpty) ...[
          buildSectionTitle('HÔM NAY'),

          ...todayNotifications.map(
            (item) => Column(
              children: [
                buildNotificationTile(item),
                const Divider(
                  height: 1,
                  indent: 16,
                  endIndent: 16,
                ),
              ],
            ),
          ),
        ],

        // NHÓM TRƯỚC ĐÓ
        if (previousNotifications.isNotEmpty) ...[
          buildSectionTitle('TRƯỚC ĐÓ'),

          ...previousNotifications.map(
            (item) => Column(
              children: [
                buildNotificationTile(item),
                if (item != previousNotifications.last)
                  const Divider(
                    height: 1,
                    indent: 16,
                    endIndent: 16,
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // THANH TIÊU ĐỀ
      appBar: AppBar(
        title: const Text(
          'Thông báo',
          style: TextStyle(fontSize: 18),
        ),

        actions: [
          IconButton(
            tooltip: 'Đánh dấu tất cả đã đọc',
            onPressed: unreadCount == 0
                ? null
                : markAllAsRead,
            icon: const Icon(
              Icons.done_all,
            ),
          ),

          const SizedBox(width: 8),
        ],
      ),

      // DANH SÁCH VÀ LÀM MỚI
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: refreshNotifications,
          color: AppColors.primary,
          child: buildNotificationList(),
        ),
      ),
    );
  }
}