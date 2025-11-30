# Theme Configuration - Coop Wallet

## ภาพรวม

โปรเจค Coop Wallet ใช้ระบบ theme แบบรวมศูนย์ ทำให้สามารถเปลี่ยนสีและรูปแบบของแอพได้ง่ายๆ ที่ไฟล์เดียว

## โครงสร้างไฟล์

```
lib/theme/
├── app_colors.dart   # กำหนดสีทั้งหมดของแอพ
└── app_theme.dart    # กำหนด ThemeData และ styling
```

## การใช้งาน

### 1. วิธีเปลี่ยนสีหลักของแอพ

แก้ไขไฟล์ `lib/theme/app_colors.dart`:

```dart
class AppColors {
  // สีฟ้า - สีหลักของแอพ
  static const Color mainBlue = Color(0xFF1A90CE);  // เปลี่ยนค่านี้

  // สีชมพู - สีเน้น (Accent)
  static const Color accentPink = Color(0xFFFA0585);  // เปลี่ยนค่านี้

  // สีส้ม - สีเน้นรอง
  static const Color accentOrange = Color(0xFFFF7B00);  // เปลี่ยนค่านี้
}
```

### 2. สีที่มีให้ใช้งาน

#### สีหลัก (Primary Colors)
- `AppColors.mainBlue` - สีฟ้าหลัก (#1A90CE)
- `AppColors.mainBlueDark` - สีฟ้าเข้ม (#1565C0)
- `AppColors.accentPink` - สีชมพูเน้น (#FA0585)
- `AppColors.accentOrange` - สีส้มเน้น (#FF7B00)

#### Gradients
- `AppColors.blueGradient` - Gradient ฟ้า
- `AppColors.pinkGradient` - Gradient ชมพู
- `AppColors.bluePinkGradient` - Gradient ฟ้า-ชมพู

#### สีสำหรับบริการ (Service Colors)
- `AppColors.serviceSavings` - ออมทรัพย์ (เขียว)
- `AppColors.serviceWallet` - วอลเล็ต (ส้ม)
- `AppColors.serviceLoan` - เงินกู้ (แดง)
- `AppColors.serviceWelfare` - สวัสดิการ (ม่วง)
- `AppColors.serviceDividend` - ปันผล (ฟ้า)
- `AppColors.serviceDocument` - เอกสาร (น้ำตาล)
- `AppColors.serviceSupport` - ช่วยเหลือ (เทอล)

#### สีสถานะ (Status Colors)
- `AppColors.success` - สำเร็จ (เขียว)
- `AppColors.error` - ข้อผิดพลาด (แดง)
- `AppColors.warning` - คำเตือน (ส้ม)
- `AppColors.info` - ข้อมูล (ฟ้า)

#### สีพื้นหลัง
- `AppColors.background` - พื้นหลังหลัก (#F5F5F5)
- `AppColors.cardBackground` - พื้นหลังการ์ด (ขาว)
- `AppColors.backgroundDark` - พื้นหลังเข้ม (#212121)

#### สีข้อความ
- `AppColors.textPrimary` - ข้อความหลัก (#212121)
- `AppColors.textSecondary` - ข้อความรอง (#757575)
- `AppColors.textHint` - ข้อความอ่อน (#9E9E9E)
- `AppColors.textOnPrimary` - ข้อความบนพื้นสีเข้ม (ขาว)

#### สีเส้นขอบ
- `AppColors.border` - เส้นขอบ (#E0E0E0)
- `AppColors.borderDark` - เส้นขอบเข้ม (#BDBDBD)

#### สีเงา (Shadow)
- `AppColors.shadowBlue` - เงาฟ้า
- `AppColors.shadowPink` - เงาชมพู
- `AppColors.shadowOrange` - เงาส้ม
- `AppColors.shadowGrey` - เงาเทา

### 3. ตัวอย่างการใช้งาน

```dart
// Import AppColors
import 'package:your_app/theme/app_colors.dart';

// ใช้สีใน Widget
Container(
  decoration: BoxDecoration(
    gradient: AppColors.blueGradient,
    borderRadius: BorderRadius.circular(16),
    boxShadow: AppColors.createCardShadow(),
  ),
  child: Text(
    'Hello',
    style: TextStyle(color: AppColors.textOnPrimary),
  ),
)
```

### 4. Helper Methods

#### สร้าง BoxShadow
```dart
AppColors.createCardShadow(
  color: AppColors.shadowBlue,  // สีเงา (ถ้าไม่ระบุจะใช้ shadowBlue)
  blurRadius: 12,               // ความเบลอ
  offset: Offset(0, 6),         // ตำแหน่งเงา
)
```

#### สร้าง Custom Gradient
```dart
AppColors.createGradient(
  startColor: AppColors.mainBlue,
  endColor: AppColors.accentPink,
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
)
```

## ตัวอย่างการปรับแต่งสีตามธีม

### ธีมสีฟ้า (ปัจจุบัน)
```dart
static const Color mainBlue = Color(0xFF1A90CE);
static const Color accentPink = Color(0xFFFA0585);
static const Color accentOrange = Color(0xFFFF7B00);
```

### ธีมสีเขียว (ตัวอย่าง)
```dart
static const Color mainBlue = Color(0xFF4CAF50);      // เปลี่ยนเป็นเขียว
static const Color accentPink = Color(0xFFFF5722);    // เปลี่ยนเป็นส้มแดง
static const Color accentOrange = Color(0xFFFFC107);  // เปลี่ยนเป็นเหลือง
```

### ธีมสีม่วง (ตัวอย่าง)
```dart
static const Color mainBlue = Color(0xFF9C27B0);      // เปลี่ยนเป็นม่วง
static const Color accentPink = Color(0xFFE91E63);    // ชมพูเข้ม
static const Color accentOrange = Color(0xFFFF9800);  // ส้ม
```

## Tips & Best Practices

1. **อย่า hard-code สี** - ใช้ `AppColors` เสมอ
   ```dart
   // ❌ ไม่ดี
   color: Color(0xFF1A90CE)

   // ✅ ดี
   color: AppColors.mainBlue
   ```

2. **ใช้สีให้เหมาะกับบริบท**
   ```dart
   // สำหรับพื้นหลังการ์ด
   color: AppColors.cardBackground

   // สำหรับข้อความบนพื้นสีเข้ม
   color: AppColors.textOnPrimary
   ```

3. **ใช้ `withValues` แทน `withOpacity`**
   ```dart
   // ❌ เก่า (deprecated)
   color: AppColors.mainBlue.withOpacity(0.5)

   // ✅ ใหม่
   color: AppColors.mainBlue.withValues(alpha: 0.5)
   ```

4. **ใช้ gradient ที่มีอยู่แล้ว**
   ```dart
   // ❌ ไม่ดี
   gradient: LinearGradient(
     colors: [AppColors.mainBlue, AppColors.mainBlueDark],
   )

   // ✅ ดี
   gradient: AppColors.blueGradient
   ```

## การทดสอบ

หลังจากเปลี่ยนสี ให้ทดสอบหน้าจอต่างๆ:
- ✅ หน้าแรก (Home)
- ✅ วอลเล็ต (Wallet)
- ✅ หุ้นสหกรณ์ (Stock)
- ✅ เงินกู้ (Loan)
- ✅ ประวัติ (History)

## สรุป

ตอนนี้คุณสามารถเปลี่ยนสีทั้งแอพได้ง่ายๆ โดยแก้ไขเพียง 3 บรรทัดใน `app_colors.dart` เท่านั้น! 🎨
