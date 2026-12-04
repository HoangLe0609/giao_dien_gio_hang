import 'package:flutter/material.dart';

import '../app_theme.dart';
import 'gd02_register_screen.dart';
import 'forgot_password_screen.dart';
import 'main_navigation_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isPasswordHidden = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  // LOGO VÀ TÊN ỨNG DỤNG
  Widget buildHeader() {
    return Column(
      children: [
        Container(
          width: 90,
          height: 90,
          decoration: const BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.shopping_bag_outlined,
            color: Colors.white,
            size: 42,
          ),
        ),

        const SizedBox(height: AppSizes.gapMedium),

        const Text(
          'ShopEasy',
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 8),

        const Text(
          'Chào mừng bạn quay trở lại!',
          style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
        ),
      ],
    );
  }

  // Ô EMAIL
  Widget buildEmailField() {
    return TextField(
      controller: emailController,
      keyboardType: TextInputType.emailAddress,
      decoration: const InputDecoration(hintText: 'Email'),
    );
  }

  // Ô MẬT KHẨU
  Widget buildPasswordField() {
    return TextField(
      controller: passwordController,
      obscureText: isPasswordHidden,
      decoration: InputDecoration(
        hintText: 'Mật khẩu',
        suffixIcon: IconButton(
          icon: Icon(
            isPasswordHidden ? Icons.visibility_off : Icons.visibility,
          ),
          onPressed: () {
            setState(() {
              isPasswordHidden = !isPasswordHidden;
            });
          },
        ),
      ),
    );
  }

  // LIÊN KẾT ĐĂNG KÝ VÀ QUÊN MẬT KHẨU
  Widget buildAccountLinks() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const RegisterPage()),
            );
          },
          child: const Text('Đăng ký'),
        ),

        TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ForgotPasswordPage()),
            );
          },
          child: const Text('Quên mật khẩu?'),
        ),
      ],
    );
  }

  // NÚT ĐĂNG NHẬP
  Widget buildLoginButton() {
    return SizedBox(
      height: AppSizes.buttonHeight,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const MainNavigationScreen()),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.fieldRadius),
          ),
        ),
        child: const Text('Đăng nhập'),
      ),
    );
  }

  // ĐƯỜNG PHÂN CÁCH
  Widget buildDivider() {
    return const Row(
      children: [
        Expanded(child: Divider()),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text('hoặc', style: TextStyle(color: AppColors.textSecondary)),
        ),
        Expanded(child: Divider()),
      ],
    );
  }

  // NÚT GOOGLE
  Widget buildGoogleButton() {
    return SizedBox(
      height: AppSizes.buttonHeight,
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Đăng nhập bằng Google')),
          );
        },
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.textPrimary,
          side: const BorderSide(color: AppColors.border),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.fieldRadius),
          ),
        ),
        child: const Text('G    Tiếp tục với Google'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSizes.pagePadding),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  buildHeader(),

                  const SizedBox(height: AppSizes.gapXLarge),

                  buildEmailField(),

                  const SizedBox(height: AppSizes.gapMedium),

                  buildPasswordField(),

                  buildAccountLinks(),

                  const SizedBox(height: AppSizes.gapMedium),

                  buildLoginButton(),

                  const SizedBox(height: AppSizes.gapLarge),

                  buildDivider(),

                  const SizedBox(height: AppSizes.gapLarge),

                  buildGoogleButton(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
