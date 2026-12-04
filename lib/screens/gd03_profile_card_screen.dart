import 'package:flutter/material.dart';
import '../app_theme.dart';

class ProfileCardScreen extends StatelessWidget {
  const ProfileCardScreen({super.key});

  // ẢNH BÌA VÀ ẢNH ĐẠI DIỆN
  Widget buildCoverAndAvatar() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // ẢNH BÌA
        Container(
          height: 150,
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.darkBlue,
                AppColors.primary,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: const Center(
            child: Icon(
              Icons.landscape_outlined,
              color: Colors.white54,
              size: 55,
            ),
          ),
        ),

        // ẢNH ĐẠI DIỆN ĐÈ LÊN ẢNH BÌA
        Positioned(
          left: 0,
          right: 0,
          bottom: -48,
          child: Center(
            child: Container(
              padding: const EdgeInsets.all(5),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const CircleAvatar(
                radius: 48,
                backgroundColor: AppColors.fieldBackground,
                child: Icon(
                  Icons.person,
                  color: AppColors.darkBlue,
                  size: 55,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // THÔNG TIN CÁ NHÂN
  Widget buildProfileInfo() {
    return Column(
      children: [
        const Text(
          'Lê Minh Hoàng',
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),

        const SizedBox(height: 6),

        const Text(
          'Sinh viên',
          style: TextStyle(
            fontSize: 14,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  // MỘT CỘT THỐNG KÊ
  Widget buildStat(String number, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(
            number,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  // BA CỘT THỐNG KÊ
  Widget buildStatistics() {
    return Row(
      children: [
        buildStat('120', 'Bài viết'),
        buildStat('2.5K', 'Người theo dõi'),
        buildStat('180', 'Đang theo dõi'),
      ],
    );
  }

  // HAI NÚT THEO TỶ LỆ 3:2
  Widget buildActions() {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: SizedBox(
            height: 45,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Theo dõi'),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          flex: 2,
          child: SizedBox(
            height: 45,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: const BorderSide(
                  color: AppColors.primary,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Nhắn tin'),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(
            AppSizes.pagePadding,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 420,
              ),
              child: Card(
                clipBehavior: Clip.antiAlias,
                elevation: 3,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: const BorderSide(
                    color: AppColors.border,
                  ),
                ),
                child: Column(
                  children: [
                    buildCoverAndAvatar(),

                    const SizedBox(height: 60),

                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          buildProfileInfo(),

                          const SizedBox(height: 20),

                          const Divider(),

                          const SizedBox(height: 15),

                          buildStatistics(),

                          const SizedBox(height: 25),

                          buildActions(),
                        ],
                      ),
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