import 'package:flutter/material.dart';

class AppConstants {
  // Sur émulateur Android, localhost = 10.0.2.2
  // Sur téléphone physique (USB), remplace par l'IP locale de ton PC, ex: http://192.168.1.x:8080
  static const String baseUrl = 'http://10.0.2.2:8080';

  static const String appName = 'BadWallet';
}

class AppColors {
  static const Color primary = Color(0xFF1A73E8);
  static const Color primaryDark = Color(0xFF0D47A1);
  static const Color background = Color(0xFFF5F7FA);
  static const Color success = Color(0xFF2E7D32);
  static const Color error = Color(0xFFD32F2F);
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF757575);
}
