import 'dart:ui';

class BankCard {
  final String cardNumber;
  final String expiryDate;
  final String cardType;
  final String cardHolder;
  final String lastFourDigits;
  final String formattedCardNumber;
  final List<Color> gradientColors;
  final double balance;

  BankCard({
    required this.cardNumber,
    required this.expiryDate,
    required this.cardType,
    required this.cardHolder,
    this.gradientColors = const [
      Color(0xFF667EEA),
      Color(0xFF764BA2),
    ],
    this.balance = 1250.50,
  })  : lastFourDigits = cardNumber.substring(cardNumber.length - 4),
        formattedCardNumber = _formatCardNumber(cardNumber);

  static String _formatCardNumber(String number) {
    final cleaned = number.replaceAll(RegExp(r'\s+'), '');
    final groups = <String>[];
    for (int i = 0; i < cleaned.length; i += 4) {
      final end = i + 4;
      groups.add(cleaned.substring(i, end > cleaned.length ? cleaned.length : end));
    }
    return groups.join(' ');
  }

  Map<String, dynamic> toJson() => {
        'cardNumber': cardNumber,
        'expiryDate': expiryDate,
        'cardType': cardType,
        'cardHolder': cardHolder,
        'balance': balance,
      };

  factory BankCard.fromJson(Map<String, dynamic> json) => BankCard(
        cardNumber: json['cardNumber'],
        expiryDate: json['expiryDate'],
        cardType: json['cardType'],
        cardHolder: json['cardHolder'],
        balance: json['balance'],
      );
}