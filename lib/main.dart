import 'package:flutter/material.dart';

import 'app_theme.dart';
import 'screens/gd01_login_screen.dart';
import 'screens/gd02_register_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/gd03_profile_card_screen.dart';
import 'screens/gd04_settings_screen.dart';
import 'screens/gd05_product_card_screen.dart';
import 'screens/gd06_product_list_screen.dart';
import 'screens/gd07_product_detail_screen.dart';
import 'screens/gd08_cart_screen.dart';
import 'screens/gd09_notifications_screen.dart';
import 'screens/gd10_account_screen.dart';
import 'screens/gd11_dashboard_screen.dart';
import 'screens/gd12_chat_screen.dart';
import 'screens/gd13_onboarding_screen.dart';
import 'screens/gd14_empty_state_screen.dart';
import 'screens/gd15_weather_card_screen.dart';
import 'screens/gd16_orders_tab_screen.dart';
import 'screens/main_navigation_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ShopEasy',
      theme: AppTheme.light,
      home: const OnboardingScreen(),
    );
  }
}
