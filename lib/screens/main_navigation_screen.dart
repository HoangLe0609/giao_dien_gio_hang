import 'package:flutter/material.dart';

import '../app_theme.dart';
import 'gd06_product_list_screen.dart';
import 'gd09_notifications_screen.dart';
import 'gd10_account_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() =>
      _MainNavigationScreenState();
}

class _MainNavigationScreenState
    extends State<MainNavigationScreen> {

  // TAB ĐANG ĐƯỢC CHỌN
  int selectedIndex = 0;

  // BA MÀN HÌNH CHÍNH
  final List<Widget> screens = const [
    ProductListScreen(),
    AccountScreen(),
    NotificationsScreen(),
  ];

  // THANH ĐIỀU HƯỚNG
  Widget buildBottomNavigation() {
    return NavigationBar(
      backgroundColor: Colors.white,
      indicatorColor: AppColors.primary.withOpacity(0.12),
      selectedIndex: selectedIndex,

      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,

      onDestinationSelected: (index) {
        setState(() {
          selectedIndex = index;
        });
      },

      destinations: const [
        // TRANG CHỦ
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: 'Trang chủ',
        ),

        // TÀI KHOẢN
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          selectedIcon: Icon(Icons.person),
          label: 'Tài khoản',
        ),

        // THÔNG BÁO
        NavigationDestination(
          icon: Icon(Icons.notifications_outlined),
          selectedIcon: Icon(Icons.notifications),
          label: 'Thông báo',
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // HIỂN THỊ MÀN HÌNH ĐƯỢC CHỌN
      body: IndexedStack(
        index: selectedIndex,
        children: screens,
      ),

      // THANH ĐIỀU HƯỚNG LUÔN ĐƯỢC GIỮ CỐ ĐỊNH
      bottomNavigationBar: buildBottomNavigation(),
    );
  }
}