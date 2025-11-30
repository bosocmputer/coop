import 'package:flutter/material.dart';
import '../../models/loan_contract_detail.dart';
import '../../widgets/loan_detail/loan_detail_header_card.dart';
import '../../widgets/loan_detail/loan_detail_summary_grid.dart';
import '../../widgets/loan_detail/contract_details_card.dart';
import '../../widgets/loan_detail/installment_card.dart';
import '../../theme/app_colors.dart';

class LoanDetailPage extends StatelessWidget {
  final String loanType;
  final String? loanId;

  const LoanDetailPage({super.key, this.loanType = 'เงินกู้สามัญ', this.loanId});

  @override
  Widget build(BuildContext context) {
    // Mock data
    final contract = LoanContractDetail.getMockData();
    final upcomingInstallment = InstallmentItem.getMockUpcoming();
    final paidInstallments = InstallmentItem.getMockPaidInstallments();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Blue Header with gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [AppColors.mainBlue, AppColors.mainBlueDark]),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: AppColors.textOnPrimary),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    Expanded(
                      child: Text(
                        loanType,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: AppColors.textOnPrimary, fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
            ),
          ),
          // Scrollable content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Section 1: Header card
                  LoanDetailHeaderCard(contract: contract),
                  // Section 2: Summary grid
                  LoanDetailSummaryGrid(contract: contract),
                  // Section 3: Contract details
                  ContractDetailsCard(contract: contract),
                  // Section 4: Repayment schedule
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(color: AppColors.mainBlue.withOpacity(0.1), shape: BoxShape.circle),
                          child: const Icon(Icons.calendar_month, color: AppColors.mainBlue, size: 20),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          'ตารางการชำระ',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                        ),
                      ],
                    ),
                  ),
                  // Upcoming payment
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                    child: Text(
                      'รอชำระ',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.warning),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: InstallmentCard(installment: upcomingInstallment),
                  ),
                  // Paid installments
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: Text(
                      'ชำระแล้ว ${paidInstallments.length} งวด',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.success),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(children: paidInstallments.map((installment) => InstallmentCard(installment: installment)).toList()),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
