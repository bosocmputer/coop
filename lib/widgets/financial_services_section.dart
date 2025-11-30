import 'package:flutter/material.dart';
import '../screens/coop_stock_tab.dart';
import '../screens/pin_verification_screen.dart';
import '../screens/loan_overview_page.dart';
import '../screens/wallet/wallet_detail_page.dart';
import '../theme/app_colors.dart';

class FinancialServicesSection extends StatelessWidget {
  const FinancialServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: AppColors.shadowGrey, blurRadius: 10, offset: const Offset(0, 2))],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(color: AppColors.accentPink.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                child: const Icon(Icons.savings, color: AppColors.accentPink, size: 20),
              ),
              const SizedBox(width: 10),
              const Text(
                'บริการด้านการเงิน',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildServiceButton(
                context: context,
                icon: Icons.show_chart,
                label: 'หุ้นสหกรณ์',
                color: AppColors.mainBlue,
                onTap: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => const CoopStockTab()));
                },
              ),
              _buildServiceButton(context: context, icon: Icons.account_balance, label: 'ออมทรัพย์', color: AppColors.serviceSavings, onTap: () {}),
              _buildServiceButton(
                context: context,
                icon: Icons.account_balance_wallet,
                label: 'วอลเล็ต',
                color: AppColors.accentOrange,
                onTap: () async {
                  final result = await Navigator.of(context).push(MaterialPageRoute(builder: (context) => const PinVerificationScreen(type: PinVerificationType.wallet)));

                  if (result == true && context.mounted) {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => const WalletDetailPage()));
                  }
                },
              ),
              _buildServiceButton(
                context: context,
                icon: Icons.attach_money,
                label: 'เงินกู้',
                color: AppColors.serviceLoan,
                onTap: () async {
                  final result = await Navigator.of(context).push(MaterialPageRoute(builder: (context) => const PinVerificationScreen(type: PinVerificationType.loan)));

                  if (result == true && context.mounted) {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => const LoanOverviewPage()));
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildServiceButton({required BuildContext context, required IconData icon, required String label, required Color color, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(color: color.withValues(alpha: 0.1), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: 70,
            child: Text(
              label,
              style: const TextStyle(fontSize: 12, color: AppColors.textSecondary, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
              maxLines: 2,
            ),
          ),
        ],
      ),
    );
  }
}
