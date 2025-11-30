enum PaymentStatus {
  paid, // ชำระแล้ว
  pending, // รอชำระ
}

class PaymentHistoryItem {
  final String id;
  final String loanType;
  final String date;
  final String monthYear;
  final double totalAmount;
  final double principal;
  final double interest;
  final PaymentStatus status;

  const PaymentHistoryItem({
    required this.id,
    required this.loanType,
    required this.date,
    required this.monthYear,
    required this.totalAmount,
    required this.principal,
    required this.interest,
    required this.status,
  });

  static List<PaymentHistoryItem> getMockData() {
    return const [
      // December 2568 (Pending)
      PaymentHistoryItem(
        id: 'PAY-005',
        loanType: 'เงินกู้สามัญ',
        date: '5 ธ.ค. 2568',
        monthYear: 'ธันวาคม 2568',
        totalAmount: 8750,
        principal: 8333,
        interest: 417,
        status: PaymentStatus.pending,
      ),
      PaymentHistoryItem(
        id: 'PAY-006',
        loanType: 'เงินกู้ฉุกเฉิน',
        date: '5 ธ.ค. 2568',
        monthYear: 'ธันวาคม 2568',
        totalAmount: 5250,
        principal: 5000,
        interest: 250,
        status: PaymentStatus.pending,
      ),
      // November 2568 (Paid)
      PaymentHistoryItem(
        id: 'PAY-003',
        loanType: 'เงินกู้สามัญ',
        date: '5 พ.ย. 2568',
        monthYear: 'พฤศจิกายน 2568',
        totalAmount: 8750,
        principal: 8333,
        interest: 417,
        status: PaymentStatus.paid,
      ),
      PaymentHistoryItem(
        id: 'PAY-004',
        loanType: 'เงินกู้ฉุกเฉิน',
        date: '5 พ.ย. 2568',
        monthYear: 'พฤศจิกายน 2568',
        totalAmount: 5250,
        principal: 5000,
        interest: 250,
        status: PaymentStatus.paid,
      ),
      // October 2568 (Paid)
      PaymentHistoryItem(
        id: 'PAY-001',
        loanType: 'เงินกู้สามัญ',
        date: '5 ต.ค. 2568',
        monthYear: 'ตุลาคม 2568',
        totalAmount: 8750,
        principal: 8333,
        interest: 417,
        status: PaymentStatus.paid,
      ),
    ];
  }
}

class PaymentSummary {
  final double totalPaid;
  final double totalPending;
  final int countPaid;
  final int countPending;

  const PaymentSummary({required this.totalPaid, required this.totalPending, required this.countPaid, required this.countPending});

  static PaymentSummary fromItems(List<PaymentHistoryItem> items) {
    double paid = 0;
    double pending = 0;
    int paidCount = 0;
    int pendingCount = 0;

    for (final item in items) {
      if (item.status == PaymentStatus.paid) {
        paid += item.totalAmount;
        paidCount++;
      } else {
        pending += item.totalAmount;
        pendingCount++;
      }
    }

    return PaymentSummary(totalPaid: paid, totalPending: pending, countPaid: paidCount, countPending: pendingCount);
  }
}
