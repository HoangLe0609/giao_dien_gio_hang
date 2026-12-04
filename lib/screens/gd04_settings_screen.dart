import 'package:flutter/material.dart';

import '../app_theme.dart';
import 'gd01_login_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // TRẠNG THÁI CÔNG TẮC
  bool isNotificationEnabled = true;
  bool isDarkModeEnabled = false;
  bool isRememberLoginEnabled = true;

  // GIÁ TRỊ ĐANG CHỌN
  String selectedLanguage = 'Tiếng Việt';
  String selectedFontSize = 'Vừa';

  // TIÊU ĐỀ NHÓM
  Widget buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 8, left: 12),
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

  // ICON CHO MỖI MỤC
  Widget buildSettingIcon(IconData icon) {
    return CircleAvatar(
      radius: 19,
      backgroundColor: AppColors.fieldBackground,
      child: Icon(icon, color: AppColors.textSecondary, size: 20),
    );
  }

  // MỘT CÔNG TẮC CÀI ĐẶT
  Widget buildSwitchTile({
    required IconData icon,
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SwitchListTile(
      secondary: buildSettingIcon(icon),
      title: Text(title, style: const TextStyle(fontSize: 14)),
      value: value,
      activeThumbColor: AppColors.primary,
      onChanged: onChanged,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12),
    );
  }

  // MỘT MỤC CÀI ĐẶT CÓ MŨI TÊN
  Widget buildMenuTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: buildSettingIcon(icon),
      title: Text(title, style: const TextStyle(fontSize: 14)),
      trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12),
    );
  }

  // HIỂN THỊ BOTTOM SHEET CHỌN GIÁ TRỊ
  Future<void> showOptionSheet({
    required String title,
    required List<String> options,
    required String currentValue,
    required ValueChanged<String> onSelected,
  }) async {
    final result = await showModalBottomSheet<String>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(top: 20, bottom: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                ...options.map(
                  (option) => ListTile(
                    title: Text(option),
                    trailing: option == currentValue
                        ? const Icon(Icons.check, color: AppColors.primary)
                        : null,
                    onTap: () {
                      Navigator.pop(sheetContext, option);
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );

    if (result != null && mounted) {
      setState(() {
        onSelected(result);
      });
    }
  }

  // CHỌN NGÔN NGỮ
  void showLanguageOptions() {
    showOptionSheet(
      title: 'Chọn ngôn ngữ',
      options: ['Tiếng Việt', 'English'],
      currentValue: selectedLanguage,
      onSelected: (value) {
        selectedLanguage = value;
      },
    );
  }

  // CHỌN CỠ CHỮ
  void showFontSizeOptions() {
    showOptionSheet(
      title: 'Chọn cỡ chữ',
      options: ['Nhỏ', 'Vừa', 'Lớn'],
      currentValue: selectedFontSize,
      onSelected: (value) {
        selectedFontSize = value;
      },
    );
  }

  // HIỂN THỊ THÔNG TIN ỨNG DỤNG
  void showAboutApp() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.apps, size: 50, color: AppColors.primary),
                const SizedBox(height: 12),
                const Text(
                  'ShopEasy',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Phiên bản 1.0.0',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('Đóng'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // HỘP THOẠI XÁC NHẬN ĐĂNG XUẤT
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

    // CHỈ XỬ LÝ KHI NGƯỜI DÙNG XÁC NHẬN
    if (result == true && mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
        (route) => false,
      );
    }
  }

  // NÚT ĐĂNG XUẤT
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
      appBar: AppBar(
        title: const Text('Cài đặt', style: TextStyle(fontSize: 18)),
      ),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
          children: [
            // NHÓM TÀI KHOẢN
            buildSectionTitle('TÀI KHOẢN'),

            buildSwitchTile(
              icon: Icons.notifications_outlined,
              title: 'Nhận thông báo',
              value: isNotificationEnabled,
              onChanged: (value) {
                setState(() {
                  isNotificationEnabled = value;
                });
              },
            ),

            const Divider(height: 1, indent: 12, endIndent: 12),

            buildSwitchTile(
              icon: Icons.dark_mode_outlined,
              title: 'Chế độ tối',
              value: isDarkModeEnabled,
              onChanged: (value) {
                setState(() {
                  isDarkModeEnabled = value;
                });
              },
            ),

            const Divider(height: 1, indent: 12, endIndent: 12),

            buildSwitchTile(
              icon: Icons.login_outlined,
              title: 'Nhớ đăng nhập',
              value: isRememberLoginEnabled,
              onChanged: (value) {
                setState(() {
                  isRememberLoginEnabled = value;
                });
              },
            ),

            // NHÓM ỨNG DỤNG
            buildSectionTitle('ỨNG DỤNG'),

            buildMenuTile(
              icon: Icons.language,
              title: 'Ngôn ngữ',
              onTap: showLanguageOptions,
            ),

            const Divider(height: 1, indent: 12, endIndent: 12),

            buildMenuTile(
              icon: Icons.text_fields,
              title: 'Cỡ chữ',
              onTap: showFontSizeOptions,
            ),

            const Divider(height: 1, indent: 12, endIndent: 12),

            buildMenuTile(
              icon: Icons.info_outline,
              title: 'Về ứng dụng',
              onTap: showAboutApp,
            ),

            const SizedBox(height: 32),

            // NÚT ĐĂNG XUẤT
            buildLogoutButton(),
          ],
        ),
      ),
    );
  }
}
