class StockTransaction {
  final String monthYear;
  final String type; // "ซื้อ", "ขาย", "ปรับปรุง"
  final double pricePerShare;
  final double quantity;
  final double amount;
  final String dateTimeText;

  // Detail fields
  final String? orderDate;
  final double? fee;
  final double? tax;
  final String? paymentAccountName;
  final String? paymentDate;
  final String? paymentRefNo;
  final String? receiveAccountName;
  final String? receiveRefNo;

  StockTransaction({
    required this.monthYear,
    required this.type,
    required this.pricePerShare,
    required this.quantity,
    required this.amount,
    required this.dateTimeText,
    this.orderDate,
    this.fee,
    this.tax,
    this.paymentAccountName,
    this.paymentDate,
    this.paymentRefNo,
    this.receiveAccountName,
    this.receiveRefNo,
  });

  // Computed properties
  bool get isBuy => type == 'ซื้อ';
  String get statusText => '$type กองทุนหุ้น';
  double get grossAmount => pricePerShare * quantity;
  double get netAmount => grossAmount + (fee ?? 0) + (tax ?? 0);
  String get mainAmountText => '${amount.abs().toStringAsFixed(2)} บาท';

  // Mock data
  static List<StockTransaction> getMockData() {
    return [
      StockTransaction(
        monthYear: 'พฤษภาคม 2568',
        type: 'ขาย',
        pricePerShare: 50.0,
        quantity: 10.0,
        amount: -499.45,
        dateTimeText: '15 พ.ค. 2568 - 11.32 น.',
        orderDate: '15 พฤษภาคม 2568',
        fee: 0.55,
        tax: 0.00,
        paymentAccountName: 'หุ้นสหกรณ์',
        paymentDate: '15 พฤษภาคม 2568',
        paymentRefNo: 'TXN20250515001',
        receiveAccountName: 'วอลเล็ตสหกรณ์',
        receiveRefNo: 'RCV20250515001',
      ),
      StockTransaction(
        monthYear: 'เมษายน 2568',
        type: 'ซื้อ',
        pricePerShare: 50.0,
        quantity: 2.0,
        amount: 100.00,
        dateTimeText: '10 เม.ย. 2568 - 09.15 น.',
        orderDate: '10 เมษายน 2568',
        fee: 0.00,
        tax: 0.00,
        paymentAccountName: 'วอลเล็ตสหกรณ์',
        paymentDate: '10 เมษายน 2568',
        paymentRefNo: 'TXN20250410001',
        receiveAccountName: 'หุ้นสหกรณ์',
        receiveRefNo: 'RCV20250410001',
      ),
      StockTransaction(
        monthYear: 'มีนาคม 2568',
        type: 'ซื้อ',
        pricePerShare: 50.0,
        quantity: 1.0,
        amount: 50.00,
        dateTimeText: '05 มี.ค. 2568 - 14.20 น.',
      ),
      StockTransaction(
        monthYear: 'มีนาคม 2568',
        type: 'ปรับปรุง',
        pricePerShare: 50.0,
        quantity: 1.0,
        amount: 50.00,
        dateTimeText: '01 มี.ค. 2568 - 10.00 น.',
      ),
      StockTransaction(
        monthYear: 'กุมภาพันธ์ 2568',
        type: 'ซื้อ',
        pricePerShare: 50.0,
        quantity: 2.0,
        amount: 100.00,
        dateTimeText: '20 ก.พ. 2568 - 16.45 น.',
      ),
      StockTransaction(
        monthYear: 'มกราคม 2568',
        type: 'ซื้อ',
        pricePerShare: 50.0,
        quantity: 3.0,
        amount: 150.00,
        dateTimeText: '15 ม.ค. 2568 - 13.30 น.',
      ),
      StockTransaction(
        monthYear: 'ธันวาคม 2567',
        type: 'ขาย',
        pricePerShare: 50.0,
        quantity: 1.0,
        amount: -50.00,
        dateTimeText: '25 ธ.ค. 2567 - 11.00 น.',
      ),
    ];
  }
}
