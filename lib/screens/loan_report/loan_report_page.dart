import 'package:flutter/material.dart';
import '../../models/loan_report_item.dart';
import '../../widgets/loan_report/loan_report_summary_card.dart';
import '../../widgets/loan_report/active_loan_card.dart';
import '../../widgets/loan_report/completed_loan_card.dart';
import '../../theme/app_colors.dart';

class LoanReportPage extends StatelessWidget {
  const LoanReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock data
    final summary = LoanSummary.getMockSummary();
    final activeLoans = LoanReportItem.getMockActiveLoans();
    final completedLoans = LoanReportItem.getMockCompletedLoans();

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
                    const Expanded(
                      child: Text(
                        'รายงานเงินกู้ทั้งหมด',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColors.textOnPrimary, fontSize: 20, fontWeight: FontWeight.bold),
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
                  // Summary card
                  LoanReportSummaryCard(summary: summary),
                  // Active loans section
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'กำลังชำระ (${activeLoans.length})',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(children: activeLoans.map((loan) => ActiveLoanCard(loan: loan)).toList()),
                  ),
                  const SizedBox(height: 20),
                  // Completed loans section
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'ชำระครบแล้ว (${completedLoans.length})',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(children: completedLoans.map((loan) => CompletedLoanCard(loan: loan)).toList()),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
