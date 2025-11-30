import 'package:flutter/material.dart';
import '../../models/top_up_models.dart';
import '../../theme/app_colors.dart';

class WalletTopUpPage extends StatelessWidget {
  const WalletTopUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    final linkedAccount = LinkedBankAccount.getMockLinkedAccount();
    final banks = BankItem.getMockBanks();
    final otherChannels = OtherTopUpChannel.getMockChannels();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Header
          Container(
            decoration: const BoxDecoration(gradient: AppColors.blueGradient),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0),
                child: Column(
                  children: [
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back, color: AppColors.textOnPrimary),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                        const Expanded(
                          child: Text(
                            'เติมเงินเข้าบัญชี วอลเล็ต',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: AppColors.textOnPrimary, fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(width: 48),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // Subtitle with security badge
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('เติมเงินผ่านบัญชีธนาคารของฉัน', style: TextStyle(color: AppColors.textOnPrimary.withValues(alpha: 0.9), fontSize: 14)),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(color: AppColors.textOnPrimary.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(12)),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.lock, size: 12, color: AppColors.success),
                              SizedBox(width: 4),
                              Text(
                                '100% Secure',
                                style: TextStyle(color: AppColors.success, fontSize: 11, fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
          ),
          // Content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Section 1: Linked Bank Account
                  _buildLinkedAccountSection(context, linkedAccount),
                  // Section 2: Top Up via Banks
                  _buildBankGridSection(context, banks),
                  // Section 3: Other Top Up Methods
                  _buildOtherMethodsSection(context, otherChannels),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLinkedAccountSection(BuildContext context, LinkedBankAccount? account) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: AppColors.shadowGrey, blurRadius: 4, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          // Linked account info
          if (account != null) ...[
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(color: AppColors.success.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
              child: const Icon(Icons.account_balance, color: AppColors.success, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    account.accountName,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 2),
                  Text('${account.bankName} ${account.accountNumber}', style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                ],
              ),
            ),
          ] else ...[
            Expanded(
              child: Text('ยังไม่มีบัญชีที่เชื่อมต่อ', style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
            ),
          ],
          // Link bank button
          GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('เชื่อมบัญชีธนาคาร')));
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(color: AppColors.mainBlue.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(20)),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: const BoxDecoration(color: AppColors.mainBlue, shape: BoxShape.circle),
                    child: const Icon(Icons.add, color: AppColors.textOnPrimary, size: 16),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'เชื่อมบัญชีธนาคาร',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.mainBlue),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBankGridSection(BuildContext context, List<BankItem> banks) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section title
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: AppColors.mainBlue.withValues(alpha: 0.1), shape: BoxShape.circle),
                child: const Icon(Icons.account_balance, color: AppColors.mainBlue, size: 20),
              ),
              const SizedBox(width: 10),
              const Text(
                'เติมเงินผ่านธนาคาร',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
              ),
            ],
          ),
        ),
        // Bank grid
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [BoxShadow(color: AppColors.shadowGrey, blurRadius: 4, offset: const Offset(0, 2))],
          ),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4, childAspectRatio: 0.9, crossAxisSpacing: 8, mainAxisSpacing: 16),
            itemCount: banks.length,
            itemBuilder: (context, index) {
              final bank = banks[index];
              return _BankItem(
                bank: bank,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('เลือกธนาคาร: ${bank.name}')));
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildOtherMethodsSection(BuildContext context, List<OtherTopUpChannel> channels) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section title
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: AppColors.warning.withValues(alpha: 0.1), shape: BoxShape.circle),
                child: const Icon(Icons.more_horiz, color: AppColors.warning, size: 20),
              ),
              const SizedBox(width: 10),
              const Text(
                'เติมเงินด้วยวิธีอื่น',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
              ),
            ],
          ),
        ),
        // Other methods grid
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: channels.map((channel) {
              return _OtherChannelItem(
                channel: channel,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('เลือก: ${channel.name}')));
                },
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _BankItem extends StatelessWidget {
  final BankItem bank;
  final VoidCallback onTap;

  const _BankItem({required this.bank, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = Color(int.parse(bank.color));
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
              border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
            ),
            child: Center(
              child: Text(
                bank.code.substring(0, 1),
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            bank.code,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
          ),
        ],
      ),
    );
  }
}

class _OtherChannelItem extends StatelessWidget {
  final OtherTopUpChannel channel;
  final VoidCallback onTap;

  const _OtherChannelItem({required this.channel, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = Color(int.parse(channel.color));
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(color: color.withValues(alpha: 0.1), shape: BoxShape.circle),
            child: Center(
              child: Text(
                channel.icon,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            channel.name,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.textPrimary),
          ),
        ],
      ),
    );
  }
}
