enum TransactionType {
  income, // รายรับ
  expense, // รายจ่าย
}

class WalletTransaction {
  final String id;
  final TransactionType type;
  final String description;
  final double amount;
  final String dateTime;
  final String month; // For filtering

  const WalletTransaction({required this.id, required this.type, required this.description, required this.amount, required this.dateTime, required this.month});

  static List<WalletTransaction> getMockData() {
    return const [
      // This month (ธันวาคม 2568)
      WalletTransaction(
        id: 'TXN-001',
        type: TransactionType.expense,
        description: 'ชำระค่าสินค้าและบริการ',
        amount: -100.00,
        dateTime: '5 ธ.ค. 2568   10:58:01',
        month: 'เดือนนี้',
      ),
      WalletTransaction(id: 'TXN-002', type: TransactionType.income, description: 'เติมเงิน', amount: 100.00, dateTime: '4 ธ.ค. 2568   09:10:01', month: 'เดือนนี้'),
      WalletTransaction(id: 'TXN-003', type: TransactionType.income, description: 'เติมเงิน', amount: 100.00, dateTime: '1 ธ.ค. 2568   12:15:01', month: 'เดือนนี้'),
      // November (พฤศจิกายน)
      WalletTransaction(
        id: 'TXN-004',
        type: TransactionType.expense,
        description: 'ชำระค่าสินค้าและบริการ',
        amount: -250.00,
        dateTime: '28 พ.ย. 2568   14:30:00',
        month: 'พฤศจิกายน',
      ),
      WalletTransaction(id: 'TXN-005', type: TransactionType.income, description: 'โอนเงินเข้า', amount: 500.00, dateTime: '20 พ.ย. 2568   11:00:00', month: 'พฤศจิกายน'),
      WalletTransaction(id: 'TXN-006', type: TransactionType.expense, description: 'จ่ายบิลค่าไฟฟ้า', amount: -350.00, dateTime: '15 พ.ย. 2568   09:45:00', month: 'พฤศจิกายน'),
      // October (ตุลาคม)
      WalletTransaction(id: 'TXN-007', type: TransactionType.income, description: 'เติมเงิน', amount: 1000.00, dateTime: '25 ต.ค. 2568   16:20:00', month: 'ตุลาคม'),
      WalletTransaction(id: 'TXN-008', type: TransactionType.expense, description: 'ชำระค่าสินค้าและบริการ', amount: -450.00, dateTime: '18 ต.ค. 2568   13:15:00', month: 'ตุลาคม'),
    ];
  }
}
