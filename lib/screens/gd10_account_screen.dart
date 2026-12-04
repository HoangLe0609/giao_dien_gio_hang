import 'package:flutter/material.dart';

import '../app_theme.dart';
import 'gd01_login_screen.dart';
import 'gd03_profile_card_screen.dart';
import 'gd04_settings_screen.dart';
import 'gd11_dashboard_screen.dart';
import 'gd16_orders_tab_screen.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  // Hàm điều hướng đến màn hình khác
  void navigateToScreen(Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
  }

  // THÔNG TIN TÀI KHOẢN
  final String userName = 'Lê Minh Hoàng';
  final String userEmail = 'leminhhoang@gmail.com';

  // ICON ẢNH ĐẠI DIỆN
  IconData avatarIcon = Icons.person;

  // =================================================
  // PHẦN ĐẦU VÀ ẢNH ĐẠI DIỆN
  // =================================================

  Widget buildProfileHeader() {
    return SizedBox(
      height: 200,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // NỀN CHUYỂN SẮC
          Container(
            height: 150,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.darkBlue, AppColors.primary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // ẢNH ĐẠI DIỆN
          Positioned(
            top: 102,
            left: 0,
            right: 0,
            child: Center(
              child: GestureDetector(
                onTap: showAvatarOptions,
                child: Container(
                  padding: const EdgeInsets.all(5),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: CircleAvatar(
                    radius: 45,
                    backgroundColor: AppColors.fieldBackground,
                    child: Icon(
                      avatarIcon,
                      size: 50,
                      color: AppColors.darkBlue,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =================================================
  // THÔNG TIN CÁ NHÂN
  // =================================================

  Widget buildProfileInfo() {
    return Column(
      children: [
        Text(
          userName,
          style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 6),

        Text(
          userEmail,
          style: const TextStyle(fontSize: 14, color: AppColors.textSecondary),
        ),
      ],
    );
  }

  // =================================================
  // MỘT MỤC MENU
  // =================================================

  Widget buildMenuTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: CircleAvatar(
        radius: 19,
        backgroundColor: AppColors.fieldBackground,
        child: Icon(icon, size: 20, color: AppColors.textSecondary),
      ),

      title: Text(title, style: const TextStyle(fontSize: 14)),

      trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),

      onTap: onTap,
    );
  }

  // =================================================
  // BOTTOM SHEET CHỌN ẢNH ĐẠI DIỆN
  // =================================================

  Widget buildAvatarOption({
    required IconData icon,
    required String title,
    required BuildContext sheetContext,
  }) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: AppColors.fieldBackground,
        child: Icon(icon, color: AppColors.primary),
      ),
      title: Text(title),
      onTap: () {
        Navigator.pop(sheetContext, icon);
      },
    );
  }

  Future<void> showAvatarOptions() async {
    final result = await showModalBottomSheet<IconData>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Chọn ảnh đại diện',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 12),

                buildAvatarOption(
                  icon: Icons.person,
                  title: 'Ảnh đại diện 1',
                  sheetContext: sheetContext,
                ),

                buildAvatarOption(
                  icon: Icons.face,
                  title: 'Ảnh đại diện 2',
                  sheetContext: sheetContext,
                ),

                buildAvatarOption(
                  icon: Icons.account_circle,
                  title: 'Ảnh đại diện 3',
                  sheetContext: sheetContext,
                ),
              ],
            ),
          ),
        );
      },
    );

    if (result != null && mounted) {
      setState(() {
        avatarIcon = result;
      });
    }
  }

  // =================================================
  // HIỂN THỊ THÔNG BÁO MENU
  // =================================================

  void showMenuMessage(String title) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('$title sẽ được cập nhật sau.')));
  }

  // =================================================
  // XÁC NHẬN ĐĂNG XUẤT
  // =================================================

  Future<void> confirmLogout() async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Đăng xuất'),

          content: const Text('Bạn có chắc chắn muốn đăng xuất không?'),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Hủy'),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text(
                'Đăng xuất',
                style: TextStyle(color: AppColors.danger),
              ),
            ),
          ],
        );
      },
    );

    if (result == true && mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
        (route) => false,
      );
    }
  }

  // =================================================
  // NÚT ĐĂNG XUẤT
  // =================================================

  Widget buildLogoutButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: OutlinedButton(
        onPressed: confirmLogout,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.danger,
          side: const BorderSide(color: AppColors.danger),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: const Text('Đăng xuất'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            // PHẦN ĐẦU
            buildProfileHeader(),

            // THÔNG TIN CÁ NHÂN
            buildProfileInfo(),

            const SizedBox(height: 20),

            // DANH SÁCH MENU
            buildMenuTile(
              icon: Icons.person_outline,
              title: 'Hồ sơ cá nhân',
              onTap: () {
                navigateToScreen(ProfileCardScreen());
              },
            ),

            buildMenuTile(
              icon: Icons.receipt_long_outlined,
              title: 'Đơn hàng của tôi',
              onTap: () {
                navigateToScreen(OrdersTabScreen());
              },
            ),

            buildMenuTile(
              icon: Icons.dashboard_outlined,
              title: 'Tổng quan',
              onTap: () {
                navigateToScreen(DashboardScreen());
              },
            ),

            buildMenuTile(
              icon: Icons.settings_outlined,
              title: 'Cài đặt',
              onTap: () {
                navigateToScreen(SettingsScreen());
              },
            ),

            // NÚT ĐĂNG XUẤT
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: buildLogoutButton(),
            ),
          ],
        ),
      ),
    );
  }
}
