import 'package:flutter/material.dart';
import '../../models/payment_history_item.dart';
import '../../widgets/payment_history/payment_summary_cards.dart';
import '../../widgets/payment_history/month_header.dart';
import '../../widgets/payment_history/payment_item_card.dart';
import '../../theme/app_colors.dart';

class LoanPaymentHistoryPage extends StatelessWidget {
  const LoanPaymentHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Get mock data
    final items = PaymentHistoryItem.getMockData();
    final summary = PaymentSummary.fromItems(items);
    // Group items by month
    final groupedItems = _groupByMonth(items);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Blue Header with gradient
          Container(
            decoration: const BoxDecoration(gradient: AppColors.blueGradient),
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
                        'ประวัติการชำระเงิน',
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
                  // Summary cards
                  PaymentSummaryCards(summary: summary),
                  // Monthly grouped list
                  ...groupedItems.entries.map((entry) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MonthHeader(monthYear: entry.key),
                        ...entry.value.map((item) => PaymentItemCard(item: item)),
                      ],
                    );
                  }),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Map<String, List<PaymentHistoryItem>> _groupByMonth(List<PaymentHistoryItem> items) {
    final Map<String, List<PaymentHistoryItem>> grouped = {};
    for (final item in items) {
      if (!grouped.containsKey(item.monthYear)) {
        grouped[item.monthYear] = [];
      }
      grouped[item.monthYear]!.add(item);
    }
    return grouped;
  }
}
