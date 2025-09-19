import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class CardService {
  final _storage = const FlutterSecureStorage();

  Future<void> saveCard(String cardNumber, String expiryDate, String cvv) async {
    await _storage.write(key: 'card_number', value: cardNumber);
    await _storage.write(key: 'expiry_date', value: expiryDate);
    await _storage.write(key: 'cvv', value: cvv);
  }

  Future<Map<String, String?>> getCard() async {
    String? cardNumber = await _storage.read(key: 'card_number');
    String? expiryDate = await _storage.read(key: 'expiry_date');
    String? cvv = await _storage.read(key: 'cvv');

    return {
      'card_number': cardNumber,
      'expiry_date': expiryDate,
      'cvv': cvv,
    };
  }
}
