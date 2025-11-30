class LoanType {
  final String name;
  final String description;
  final double maxAmount;
  final double interestRate;

  const LoanType({required this.name, required this.description, required this.maxAmount, required this.interestRate});

  static const List<LoanType> mockLoanTypes = [
    LoanType(name: 'เงินกู้สามัญ', description: 'เงินกู้ระยะยาวสำหรับเหตุผลทั่วไป', maxAmount: 500000.00, interestRate: 5.5),
    LoanType(name: 'เงินกู้ฉุกเฉิน', description: 'เงินกู้ด่วนสำหรับกรณีฉุกเฉิน อนุมัติเร็ว', maxAmount: 500000.00, interestRate: 6.0),
    LoanType(name: 'เงินกู้พิเศษ', description: 'เงินกู้สำหรับกิจกรรมพิเศษและโครงการ', maxAmount: 200000.00, interestRate: 5.0),
  ];
}
