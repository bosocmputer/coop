import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

enum PinVerificationType { buy, sell, loan, wallet }

class PinVerificationScreen extends StatefulWidget {
  final PinVerificationType type;

  const PinVerificationScreen({super.key, required this.type});

  @override
  State<PinVerificationScreen> createState() => _PinVerificationScreenState();
}

class _PinVerificationScreenState extends State<PinVerificationScreen> {
  final List<String> _pinDigits = [];
  final int _pinLength = 6;

  String get _title {
    switch (widget.type) {
      case PinVerificationType.buy:
        return 'ยืนยันการซื้อหุ้น';
      case PinVerificationType.sell:
        return 'ยืนยันการขายหุ้น';
      case PinVerificationType.loan:
        return 'ยืนยันการกู้เงิน';
      case PinVerificationType.wallet:
        return 'ยืนยันวอลเล็ต';
    }
  }

  IconData get _icon {
    switch (widget.type) {
      case PinVerificationType.buy:
        return Icons.shopping_cart;
      case PinVerificationType.sell:
        return Icons.sell;
      case PinVerificationType.loan:
        return Icons.attach_money;
      case PinVerificationType.wallet:
        return Icons.account_balance_wallet;
    }
  }

  void _onNumberTap(String number) {
    if (_pinDigits.length < _pinLength) {
      setState(() {
        _pinDigits.add(number);
      });

      if (_pinDigits.length == _pinLength) {
        _verifyPin();
      }
    }
  }

  void _onDeleteTap() {
    if (_pinDigits.isNotEmpty) {
      setState(() {
        _pinDigits.removeLast();
      });
    }
  }

  void _verifyPin() {
    // TODO: Implement actual PIN verification
    // For now, accept any 6-digit PIN
    Future.delayed(const Duration(milliseconds: 300), () {
      if (!mounted) return;

      // Accept any PIN for demo purposes
      Navigator.pop(context, true);
    });
  }

  void _showError() {
    setState(() {
      _pinDigits.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('รหัส PIN ไม่ถูกต้อง', style: TextStyle(fontSize: 16)),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _onForgotPin() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2)),
            ),
            const SizedBox(height: 24),
            const Icon(Icons.help_outline, size: 64, color: AppColors.warning),
            const SizedBox(height: 16),
            const Text(
              'ลืมรหัส PIN',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 12),
            const Text(
              'กรุณาติดต่อเจ้าหน้าที่สหกรณ์เพื่อรีเซ็ตรหัส PIN',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, color: AppColors.textSecondary, height: 1.5),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.mainBlue,
                      side: const BorderSide(color: AppColors.mainBlue),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('ปิด', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // TODO: Implement contact support
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.mainBlue,
                      foregroundColor: AppColors.textOnPrimary,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      elevation: 0,
                    ),
                    child: const Text('ติดต่อเจ้าหน้าที่', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cardBackground,
      appBar: AppBar(
        backgroundColor: AppColors.cardBackground,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context, false),
        ),
        title: Text(
          _title,
          style: const TextStyle(color: AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(flex: 1),
            // Icon
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: AppColors.mainBlue.withValues(alpha: 0.1), shape: BoxShape.circle),
              child: Icon(_icon, size: 48, color: AppColors.mainBlue),
            ),
            const SizedBox(height: 24),
            // Title
            const Text(
              'ระบุรหัส PIN',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 8),
            const Text('กรุณาใส่รหัส PIN 6 หลัก', style: TextStyle(fontSize: 15, color: AppColors.textSecondary)),
            const SizedBox(height: 32),
            // PIN dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _pinLength,
                (index) => Container(
                  width: 16,
                  height: 16,
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(shape: BoxShape.circle, color: index < _pinDigits.length ? AppColors.mainBlue : AppColors.border),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Forgot PIN link
            TextButton(
              onPressed: _onForgotPin,
              child: const Text(
                'ลืมรหัส PIN / ไม่มีรหัส PIN',
                style: TextStyle(fontSize: 15, color: AppColors.mainBlue, fontWeight: FontWeight.w500),
              ),
            ),
            const Spacer(flex: 2),
            // Number pad
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                children: [
                  _buildNumberRow(['1', '2', '3']),
                  const SizedBox(height: 16),
                  _buildNumberRow(['4', '5', '6']),
                  const SizedBox(height: 16),
                  _buildNumberRow(['7', '8', '9']),
                  const SizedBox(height: 16),
                  _buildNumberRow(['', '0', 'delete']),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildNumberRow(List<String> numbers) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: numbers.map((number) {
        if (number.isEmpty) {
          return const SizedBox(width: 72, height: 72);
        }

        if (number == 'delete') {
          return InkWell(
            onTap: _onDeleteTap,
            borderRadius: BorderRadius.circular(36),
            child: Container(
              width: 72,
              height: 72,
              alignment: Alignment.center,
              child: const Icon(Icons.backspace_outlined, size: 28, color: AppColors.textSecondary),
            ),
          );
        }

        return InkWell(
          onTap: () => _onNumberTap(number),
          borderRadius: BorderRadius.circular(36),
          child: Container(
            width: 72,
            height: 72,
            decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.background),
            alignment: Alignment.center,
            child: Text(
              number,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w500, color: AppColors.textPrimary),
            ),
          ),
        );
      }).toList(),
    );
  }
}
