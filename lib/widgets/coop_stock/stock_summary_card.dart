import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../screens/pin_verification_screen.dart';
import '../../screens/buy_stock/buy_stock_input_screen.dart';
import '../../screens/sell_stock/sell_stock_screen.dart';

class StockSummaryCard extends StatefulWidget {
  final int totalShares;
  final double totalValue;

  const StockSummaryCard({super.key, required this.totalShares, required this.totalValue});

  @override
  State<StockSummaryCard> createState() => _StockSummaryCardState();
}

class _StockSummaryCardState extends State<StockSummaryCard> {
  int _currentIndex = 0;

  final List<Map<String, dynamic>> _stockTypes = [
    {'name': 'ทุนเรือนหุ้น', 'shares': 2500, 'value': 125000.0, 'pricePerShare': 50.0},
    {'name': 'หุ้นการเกษตร', 'shares': 1500, 'value': 75000.0, 'pricePerShare': 50.0},
    {'name': 'หุ้น OTOP', 'shares': 800, 'value': 40000.0, 'pricePerShare': 50.0},
  ];

  Future<void> _handleBuyStock() async {
    final result = await Navigator.push(context, MaterialPageRoute(builder: (context) => const PinVerificationScreen(type: PinVerificationType.buy)));
    if (result == true && mounted) {
      // Navigate to buy stock input screen
      Navigator.push(context, MaterialPageRoute(builder: (context) => const BuyStockInputScreen()));
    }
  }

  Future<void> _handleSellStock() async {
    final result = await Navigator.push(context, MaterialPageRoute(builder: (context) => const PinVerificationScreen(type: PinVerificationType.sell)));
    if (result == true && mounted) {
      // Navigate to sell stock screen
      Navigator.push(context, MaterialPageRoute(builder: (context) => const SellStockScreen()));
    }
  }

  void _showStockTypeMenu() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)),
            ),
            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'เลือกประเภทหุ้น',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
              ),
            ),
            const SizedBox(height: 16),
            ..._stockTypes.asMap().entries.map((entry) {
              final index = entry.key;
              final stock = entry.value;
              final isSelected = index == _currentIndex;
              return InkWell(
                onTap: () {
                  setState(() {
                    _currentIndex = index;
                  });
                  Navigator.pop(context);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.mainBlue.withValues(alpha: 0.1) : null,
                    border: Border(bottom: BorderSide(color: Colors.grey[200]!, width: 1)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              stock['name'],
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: isSelected ? AppColors.mainBlue : AppColors.textPrimary),
                            ),
                            const SizedBox(height: 4),
                            Text('${stock['shares']} หุ้น • ${stock['value'].toStringAsFixed(0)} ฿', style: TextStyle(fontSize: 13, color: Colors.grey[600])),
                          ],
                        ),
                      ),
                      if (isSelected) const Icon(Icons.check_circle, color: AppColors.mainBlue, size: 24),
                    ],
                  ),
                ),
              );
            }).toList(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentStock = _stockTypes[_currentIndex];
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                currentStock['name'],
                style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500),
              ),
              InkWell(
                onTap: _showStockTypeMenu,
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: Icon(Icons.menu, color: Colors.white.withValues(alpha: 0.9), size: 20),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '${currentStock['shares']} หุ้น',
            style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            '${currentStock['value'].toStringAsFixed(0)} ฿',
            style: TextStyle(color: Colors.white.withValues(alpha: 0.95), fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          Text('มูลค่าหุ้นปัจจุบัน ณ วันนี้', style: TextStyle(color: Colors.white.withValues(alpha: 0.75), fontSize: 12)),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => _handleSellStock(),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white, width: 1.5),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                  child: const Text('ขายหุ้น', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => _handleBuyStock(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.mainBlue,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                  child: const Text('ซื้อหุ้น', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
