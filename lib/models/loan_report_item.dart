enum LoanStatus {
  active, // กำลังชำระ
  completed, // ชำระครบ
  pending, // รออนุมัติ
}

class LoanReportItem {
  final String id;
  final String name;
  final double amount;
  final double remaining;
  final int currentInstallment;
  final int totalInstallments;
  final double interestRate;
  final LoanStatus status;
  final double paidPercent;
  final String? completedDate;

  const LoanReportItem({
    required this.id,
    required this.name,
    required this.amount,
    this.remaining = 0,
    this.currentInstallment = 0,
    this.totalInstallments = 0,
    this.interestRate = 0,
    required this.status,
    this.paidPercent = 0,
    this.completedDate,
  });

  static List<LoanReportItem> getMockActiveLoans() {
    return const [
      LoanReportItem(
        id: 'LOAN-001',
        name: 'เงินกู้สามัญ',
        amount: 100000,
        remaining: 65000,
        currentInstallment: 3,
        totalInstallments: 12,
        interestRate: 5.5,
        status: LoanStatus.active,
        paidPercent: 35,
      ),
      LoanReportItem(
        id: 'LOAN-002',
        name: 'เงินกู้ฉุกเฉิน',
        amount: 30000,
        remaining: 15000,
        currentInstallment: 5,
        totalInstallments: 6,
        interestRate: 6,
        status: LoanStatus.active,
        paidPercent: 50,
      ),
    ];
  }

  static List<LoanReportItem> getMockCompletedLoans() {
    return const [
      LoanReportItem(
        id: 'LOAN-003',
        name: 'เงินกู้สามัญ',
        amount: 50000,
        currentInstallment: 10,
        totalInstallments: 10,
        status: LoanStatus.completed,
        paidPercent: 100,
        completedDate: '01/12/66',
      ),
    ];
  }

  static List<LoanReportItem> getMockPendingLoans() {
    return const [LoanReportItem(id: 'LOAN-004', name: 'เงินกู้พิเศษ', amount: 200000, status: LoanStatus.pending)];
  }
}

class LoanSummary {
  final int activeCount;
  final int completedCount;
  final int pendingCount;

  const LoanSummary({required this.activeCount, required this.completedCount, required this.pendingCount});

  static LoanSummary getMockSummary() {
    return const LoanSummary(activeCount: 2, completedCount: 1, pendingCount: 1);
  }
}
