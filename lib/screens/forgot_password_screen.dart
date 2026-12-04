import 'package:flutter/material.dart';
import '../app_theme.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() =>
      _ForgotPasswordPageState();
}

class _ForgotPasswordPageState
    extends State<ForgotPasswordPage> {

  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  // KIỂM TRA EMAIL
  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Vui lòng nhập email';
    }

    final emailRegex = RegExp(
      r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
    );

    if (!emailRegex.hasMatch(value.trim())) {
      return 'Email không đúng định dạng';
    }

    return null;
  }

  // Ô NHẬP EMAIL
  Widget buildEmailField() {
    return TextFormField(
      controller: emailController,
      validator: validateEmail,
      keyboardType: TextInputType.emailAddress,
      decoration: const InputDecoration(
        hintText: 'Nhập email của bạn',
        prefixIcon: Icon(Icons.email_outlined),
      ),
    );
  }

  // NÚT GỬI YÊU CẦU
  Widget buildSendButton() {
    return SizedBox(
      height: AppSizes.buttonHeight,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: sendResetRequest,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              AppSizes.fieldRadius,
            ),
          ),
        ),
        child: const Text(
          'Gửi yêu cầu',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // XỬ LÝ GỬI YÊU CẦU
  void sendResetRequest() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    FocusScope.of(context).unfocus();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Yêu cầu khôi phục mật khẩu đã được ghi nhận!',
        ),
        backgroundColor: Colors.green,
      ),
    );
  }

  // LIÊN KẾT QUAY LẠI
  Widget buildBackLink() {
    return TextButton(
      onPressed: () {
        Navigator.pop(context);
      },
      child: const Text(
        'Quay lại đăng nhập',
        style: TextStyle(
          color: AppColors.primary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Quên mật khẩu',
          style: TextStyle(fontSize: 18),
        ),
      ),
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
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(
                      height: AppSizes.gapXLarge,
                    ),

                    // BIỂU TƯỢNG
                    const Icon(
                      Icons.lock_reset,
                      size: 90,
                      color: AppColors.primary,
                    ),

                    const SizedBox(
                      height: AppSizes.gapLarge,
                    ),

                    // TIÊU ĐỀ
                    const Text(
                      'Khôi phục mật khẩu',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                      height: AppSizes.gapSmall,
                    ),

                    // MÔ TẢ
                    const Text(
                      'Vui lòng nhập địa chỉ Email đã đăng ký. '
                      'Chúng tôi sẽ hỗ trợ bạn khôi phục mật khẩu.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(
                      height: AppSizes.gapXLarge,
                    ),

                    buildEmailField(),

                    const SizedBox(
                      height: AppSizes.gapLarge,
                    ),

                    buildSendButton(),

                    const SizedBox(
                      height: AppSizes.gapMedium,
                    ),

                    buildBackLink(),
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