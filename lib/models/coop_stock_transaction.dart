class CoopStockTransaction {
  final String monthYear;
  final String type; // "ซื้อ", "ขาย", "ปรับปรุง"
  final int quantity;
  final double pricePerShare;
  final double amount;
  final DateTime dateTime;

  CoopStockTransaction({
    required this.monthYear,
    required this.type,
    required this.quantity,
    required this.pricePerShare,
    required this.amount,
    required this.dateTime,
  });

  String get dateTimeText {
    final months = ['', 'ม.ค.', 'ก.พ.', 'มี.ค.', 'เม.ย.', 'พ.ค.', 'มิ.ย.', 'ก.ค.', 'ส.ค.', 'ก.ย.', 'ต.ค.', 'พ.ย.', 'ธ.ค.'];
    final day = dateTime.day;
    final month = months[dateTime.month];
    final year = dateTime.year + 543;
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final second = dateTime.second.toString().padLeft(2, '0');
    return '$day $month $year – $hour.$minute.$second น.';
  }

  String get transactionText => '$type  $quantity หุ้น';
  String get priceText => 'ราคา${type == 'ซื้อ' ? 'ซื้อ' : 'ขาย'}  ${pricePerShare.toStringAsFixed(0)}  บาท';
  String get amountText => '${amount.toStringAsFixed(2)} บาท';

  // Mock data
  static List<CoopStockTransaction> getMockData() {
    return [
      CoopStockTransaction(
        monthYear: 'เมษายน 2568',
        type: 'ซื้อ',
        quantity: 2,
        pricePerShare: 50.0,
        amount: 100.00,
        dateTime: DateTime(2025, 4, 15, 11, 32, 12),
      ),
      CoopStockTransaction(
        monthYear: 'มีนาคม 2568',
        type: 'ซื้อ',
        quantity: 1,
        pricePerShare: 50.0,
        amount: 50.00,
        dateTime: DateTime(2025, 3, 15, 15, 31, 32),
      ),
      CoopStockTransaction(
        monthYear: 'มีนาคม 2568',
        type: 'ขาย',
        quantity: 1,
        pricePerShare: 50.0,
        amount: 50.00,
        dateTime: DateTime(2025, 3, 20, 10, 35, 23),
      ),
      CoopStockTransaction(
        monthYear: 'กุมภาพันธ์ 2568',
        type: 'ซื้อ',
        quantity: 1,
        pricePerShare: 50.0,
        amount: 50.00,
        dateTime: DateTime(2025, 2, 15, 10, 25, 20),
      ),
      CoopStockTransaction(
        monthYear: 'มกราคม 2568',
        type: 'ซื้อ',
        quantity: 3,
        pricePerShare: 50.0,
        amount: 150.00,
        dateTime: DateTime(2025, 1, 10, 14, 20, 15),
      ),
    ];
  }
}
