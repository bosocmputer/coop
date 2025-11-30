class BankItem {
  final String code;
  final String name;
  final String color;

  const BankItem({required this.code, required this.name, required this.color});

  static List<BankItem> getMockBanks() {
    return const [
      BankItem(code: 'TTB', name: 'ทหารไทยธนชาต', color: '0xFF1E3A8A'),
      BankItem(code: 'BBL', name: 'กรุงเทพ', color: '0xFF1E40AF'),
      BankItem(code: 'KBANK', name: 'กสิกรไทย', color: '0xFF059669'),
      BankItem(code: 'SCB', name: 'ไทยพาณิชย์', color: '0xFF7C3AED'),
      BankItem(code: 'BAY', name: 'กรุงศรี', color: '0xFFEAB308'),
      BankItem(code: 'KKP', name: 'เกียรตินาคินภัทร', color: '0xFF0284C7'),
      BankItem(code: 'KTB', name: 'กรุงไทย', color: '0xFF0EA5E9'),
      BankItem(code: 'UOB', name: 'ยูโอบี', color: '0xFF1D4ED8'),
      BankItem(code: 'GSB', name: 'ออมสิน', color: '0xFFDB2777'),
      BankItem(code: 'BAAC', name: 'ธกส.', color: '0xFF16A34A'),
      BankItem(code: 'GHB', name: 'อาคารสงเคราะห์', color: '0xFFF97316'),
      BankItem(code: 'ICBC', name: 'ไอซีบีซี', color: '0xFFDC2626'),
    ];
  }
}

class OtherTopUpChannel {
  final String name;
  final String icon;
  final String color;

  const OtherTopUpChannel({required this.name, required this.icon, required this.color});

  static List<OtherTopUpChannel> getMockChannels() {
    return const [
      OtherTopUpChannel(name: 'True Money', icon: 'T', color: '0xFFF97316'),
      OtherTopUpChannel(name: '7-Eleven', icon: '7', color: '0xFF16A34A'),
      OtherTopUpChannel(name: 'บุญเติม', icon: 'B', color: '0xFF2563EB'),
    ];
  }
}

class LinkedBankAccount {
  final String bankName;
  final String accountName;
  final String accountNumber;

  const LinkedBankAccount({required this.bankName, required this.accountName, required this.accountNumber});

  static LinkedBankAccount? getMockLinkedAccount() {
    return const LinkedBankAccount(bankName: 'KBANK', accountName: 'ไอษา ธน', accountNumber: '***-*-*1234-5');
  }
}
