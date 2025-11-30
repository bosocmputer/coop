import 'package:flutter/material.dart';

/// App Color Palette
/// สีหลักของแอพพลิเคชั่น Coop Wallet
/// เปลี่ยนสีได้ที่ไฟล์นี้ที่เดียว
class AppColors {
  AppColors._();

  // ==================== สีหลัก (Primary Colors) ====================

  /// สีฟ้า - สีหลักของแอพ
  /// ใช้สำหรับ: Header, Buttons, Cards, Primary Actions
  static const Color mainBlue = Color(0xFF1A90CE);

  /// สีฟ้าเข้ม - สำหรับ Gradient
  static const Color mainBlueDark = Color(0xFF1565C0);

  /// สีชมพู - สีเน้น (Accent)
  /// ใช้สำหรับ: Icons, Highlights, Important Text
  static const Color accentPink = Color(0xFFFA0585);

  /// สีส้ม - สีเน้นรอง
  /// ใช้สำหรับ: Icons, Highlights, Secondary Actions
  static const Color accentOrange = Color(0xFFFF7B00);

  // ==================== Gradient Presets ====================

  /// Gradient ฟ้า (Main)
  static const LinearGradient blueGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [mainBlue, mainBlueDark],
  );

  /// Gradient ชมพู (Accent)
  static const LinearGradient pinkGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFE5E5), Color(0xFFFFCCCC)],
  );

  /// Gradient ฟ้า-ชมพู (Mixed)
  static const LinearGradient bluePinkGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [mainBlue, accentPink],
  );

  // ==================== สีสำหรับบริการต่างๆ (Service Colors) ====================

  /// สีเขียว - บริการออมทรัพย์
  static const Color serviceSavings = Color(0xFF4CAF50);

  /// สีส้ม - บริการวอลเล็ต (ใช้ accentOrange แทนได้)
  static const Color serviceWallet = accentOrange;

  /// สีแดง - บริการเงินกู้
  static const Color serviceLoan = Color(0xFFE53935);

  /// สีม่วง - บริการสวัสดิการ
  static const Color serviceWelfare = Color(0xFF7B1FA2);

  /// สีฟ้า - บริการปันผล (ใช้ mainBlue แทนได้)
  static const Color serviceDividend = Color(0xFF0288D1);

  /// สีน้ำตาล - บริการเอกสาร
  static const Color serviceDocument = Color(0xFF5D4037);

  /// สีเทอล - บริการช่วยเหลือ
  static const Color serviceSupport = Color(0xFF00796B);

  // ==================== สีสถานะ (Status Colors) ====================

  /// สีเขียว - สำเร็จ
  static const Color success = Color(0xFF4CAF50);

  /// สีแดง - ข้อผิดพลาด / เตือน
  static const Color error = Color(0xFFE53935);

  /// สีส้ม - คำเตือน
  static const Color warning = Color(0xFFF57C00);

  /// สีฟ้า - ข้อมูล
  static const Color info = mainBlue;

  // ==================== สีพื้นหลัง (Background Colors) ====================

  /// สีพื้นหลังหลัก
  static const Color background = Color(0xFFF5F5F5);

  /// สีพื้นหลังการ์ด
  static const Color cardBackground = Colors.white;

  /// สีพื้นหลังเข้ม
  static const Color backgroundDark = Color(0xFF212121);

  // ==================== สีข้อความ (Text Colors) ====================

  /// สีข้อความหลัก
  static const Color textPrimary = Color(0xFF212121);

  /// สีข้อความรอง
  static const Color textSecondary = Color(0xFF757575);

  /// สีข้อความอ่อน
  static const Color textHint = Color(0xFF9E9E9E);

  /// สีข้อความบนพื้นฟ้า/สีเข้ม
  static const Color textOnPrimary = Colors.white;

  // ==================== สีเส้นขอบ (Border Colors) ====================

  /// สีเส้นขอบ
  static const Color border = Color(0xFFE0E0E0);

  /// สีเส้นขอบเข้ม
  static const Color borderDark = Color(0xFFBDBDBD);

  // ==================== สีเงา (Shadow Colors) ====================

  /// สีเงาฟ้า
  static Color shadowBlue = mainBlue.withValues(alpha: 0.3);

  /// สีเงาชมพู
  static Color shadowPink = accentPink.withValues(alpha: 0.3);

  /// สีเงาส้ม
  static Color shadowOrange = accentOrange.withValues(alpha: 0.3);

  /// สีเงาเทา
  static Color shadowGrey = Colors.black.withValues(alpha: 0.1);

  // ==================== Helper Methods ====================

  /// สร้าง BoxShadow สำหรับการ์ด
  static List<BoxShadow> createCardShadow({
    Color? color,
    double blurRadius = 12,
    Offset offset = const Offset(0, 6),
  }) {
    return [
      BoxShadow(
        color: color ?? shadowBlue,
        blurRadius: blurRadius,
        offset: offset,
      ),
    ];
  }

  /// สร้าง LinearGradient แบบกำหนดเอง
  static LinearGradient createGradient({
    required Color startColor,
    required Color endColor,
    AlignmentGeometry begin = Alignment.topLeft,
    AlignmentGeometry end = Alignment.bottomRight,
  }) {
    return LinearGradient(
      begin: begin,
      end: end,
      colors: [startColor, endColor],
    );
  }
}
