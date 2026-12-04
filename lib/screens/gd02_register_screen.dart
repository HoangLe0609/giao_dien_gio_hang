import 'package:flutter/material.dart';
import '../app_theme.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  // FORM KEY
  final _formKey = GlobalKey<FormState>();

  // CONTROLLERS
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // TRẠNG THÁI
  bool isPasswordHidden = true;
  bool isConfirmPasswordHidden = true;
  bool isAccepted = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  // VALIDATOR HỌ TÊN
  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Vui lòng nhập họ và tên';
    }
    return null;
  }

  // VALIDATOR EMAIL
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

  // VALIDATOR MẬT KHẨU
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng nhập mật khẩu';
    }

    if (value.length < 8) {
      return 'Mật khẩu phải có ít nhất 8 ký tự';
    }

    return null;
  }

  // VALIDATOR NHẬP LẠI MẬT KHẨU
  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng nhập lại mật khẩu';
    }

    if (value != passwordController.text) {
      return 'Mật khẩu nhập lại không khớp';
    }

    return null;
  }

  // Ô HỌ TÊN
  Widget buildNameField() {
    return TextFormField(
      controller: nameController,
      validator: validateName,
      keyboardType: TextInputType.name,
      textInputAction: TextInputAction.next,
      decoration: const InputDecoration(
        hintText: 'Họ và tên',
      ),
    );
  }

  // Ô EMAIL
  Widget buildEmailField() {
    return TextFormField(
      controller: emailController,
      validator: validateEmail,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      decoration: const InputDecoration(
        hintText: 'Email',
      ),
    );
  }

  // Ô MẬT KHẨU
  Widget buildPasswordField() {
    return TextFormField(
      controller: passwordController,
      validator: validatePassword,
      obscureText: isPasswordHidden,
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        hintText: 'Mật khẩu',
        suffixIcon: IconButton(
          icon: Icon(
            isPasswordHidden
                ? Icons.visibility_off
                : Icons.visibility,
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

  // Ô NHẬP LẠI MẬT KHẨU
  Widget buildConfirmPasswordField() {
    return TextFormField(
      controller: confirmPasswordController,
      validator: validateConfirmPassword,
      obscureText: isConfirmPasswordHidden,
      textInputAction: TextInputAction.done,
      decoration: InputDecoration(
        hintText: 'Nhập lại mật khẩu',
        suffixIcon: IconButton(
          icon: Icon(
            isConfirmPasswordHidden
                ? Icons.visibility_off
                : Icons.visibility,
          ),
          onPressed: () {
            setState(() {
              isConfirmPasswordHidden =
                  !isConfirmPasswordHidden;
            });
          },
        ),
      ),
    );
  }

  // CHECKBOX ĐIỀU KHOẢN
  Widget buildTermsCheckbox() {
    return Row(
      children: [
        Checkbox(
          value: isAccepted,
          activeColor: AppColors.primary,
          onChanged: (value) {
            setState(() {
              isAccepted = value ?? false;
            });
          },
        ),
        const Expanded(
          child: Text(
            'Tôi đồng ý với điều khoản sử dụng',
            style: TextStyle(fontSize: 13),
          ),
        ),
      ],
    );
  }

  // NÚT ĐĂNG KÝ
  Widget buildRegisterButton() {
    return SizedBox(
      height: AppSizes.buttonHeight,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isAccepted ? register : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          disabledBackgroundColor: Colors.grey.shade400,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              AppSizes.fieldRadius,
            ),
          ),
        ),
        child: const Text(
          'Đăng ký',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // XỬ LÝ ĐĂNG KÝ
  void register() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    FocusScope.of(context).unfocus();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Đăng ký thành công!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  // LIÊN KẾT ĐĂNG NHẬP
  Widget buildLoginLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Đã có tài khoản?',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 13,
          ),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Đăng nhập'),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tạo tài khoản',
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
                    buildNameField(),
                    const SizedBox(height: AppSizes.gapMedium),
                    buildEmailField(),
                    const SizedBox(height: AppSizes.gapMedium),
                    buildPasswordField(),
                    const SizedBox(height: AppSizes.gapMedium),
                    buildConfirmPasswordField(),
                    const SizedBox(height: AppSizes.gapSmall),
                    buildTermsCheckbox(),
                    const SizedBox(height: AppSizes.gapMedium),
                    buildRegisterButton(),
                    const SizedBox(height: AppSizes.gapSmall),
                    buildLoginLink(),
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