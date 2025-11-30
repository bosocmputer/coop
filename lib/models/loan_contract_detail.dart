class LoanContractDetail {
  final String contractNumber;
  final String loanType;
  final double loanAmount;
  final double outstandingBalance;
  final double paidPercent;
  final int currentInstallment;
  final int totalInstallments;
  final double annualInterestRate;
  final String contractDate;
  final String status;
  final double paidPrincipal;
  final double interestPaid;
  final String nextDueDate;

  const LoanContractDetail({
    required this.contractNumber,
    required this.loanType,
    required this.loanAmount,
    required this.outstandingBalance,
    required this.paidPercent,
    required this.currentInstallment,
    required this.totalInstallments,
    required this.annualInterestRate,
    required this.contractDate,
    required this.status,
    required this.paidPrincipal,
    required this.interestPaid,
    required this.nextDueDate,
  });

  static LoanContractDetail getMockData() {
    return const LoanContractDetail(
      contractNumber: '00000001',
      loanType: 'เงินกู้สามัญ',
      loanAmount: 100000,
      outstandingBalance: 65000,
      paidPercent: 35.0,
      currentInstallment: 3,
      totalInstallments: 12,
      annualInterestRate: 5.5,
      contractDate: '15 มกราคม 2568',
      status: 'กำลังชำระ',
      paidPrincipal: 35000,
      interestPaid: 834,
      nextDueDate: '5 ธ.ค.',
    );
  }
}

class InstallmentItem {
  final String dueDate;
  final double totalAmount;
  final double principal;
  final double interest;
  final bool isPaid;
  final String? paidDate;

  const InstallmentItem({required this.dueDate, required this.totalAmount, required this.principal, required this.interest, required this.isPaid, this.paidDate});

  static InstallmentItem getMockUpcoming() {
    return const InstallmentItem(dueDate: '5 ธันวาคม 2568', totalAmount: 8750, principal: 8333, interest: 417, isPaid: false);
  }

  static List<InstallmentItem> getMockPaidInstallments() {
    return const [
      InstallmentItem(dueDate: '5 พฤศจิกายน 2568', totalAmount: 8750, principal: 8333, interest: 417, isPaid: true),
      InstallmentItem(dueDate: '5 ตุลาคม 2568', totalAmount: 8750, principal: 8333, interest: 417, isPaid: true),
    ];
  }
}
