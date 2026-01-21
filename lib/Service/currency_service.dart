import 'dart:convert';

import 'package:api_course/Model/currency_model.dart';
import 'package:http/http.dart' as http;

class CurrencyService {
  // Using exchangerate-api.com (free tier)
  static const String _baseUrl = 'https://api.exchangerate-api.com/v4/latest';

  Future<CurrencyRates?> fetchExchangeRates({
    String baseCurrency = 'USD',
  }) async {
    try {
      final url = Uri.parse('$_baseUrl/$baseCurrency');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return CurrencyRates.fromJson(jsonData);
      } else {
        print('Failed to load exchange rates. Status: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Error fetching exchange rates: $e');
      return null;
    }
  }

  // Get IQD rate (Iraqi Dinar)
  Future<double?> getIQDRate() async {
    final rates = await fetchExchangeRates(baseCurrency: 'USD');
    return rates?.rates['IQD'];
  }

  // Convert currency
  double convertCurrency({
    required double amount,
    required double fromRate,
    required double toRate,
  }) {
    return (amount / fromRate) * toRate;
  }

  // Get gold price estimate (using gold-api alternative)
  Future<GoldPrice?> fetchGoldPrice() async {
    try {
      // Using a free gold price API
      final url = Uri.parse(
        'https://api.metalpriceapi.com/v1/latest?api_key=demo&base=USD&currencies=XAU',
      );
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        // XAU is gold, price is per ounce
        if (jsonData['rates'] != null && jsonData['rates']['XAU'] != null) {
          double xauRate = jsonData['rates']['XAU'].toDouble();
          double pricePerOunce = 1 / xauRate;
          return GoldPrice(
            pricePerOunce: pricePerOunce,
            pricePerGram: pricePerOunce / 31.1035,
            currency: 'USD',
            timestamp: DateTime.now(),
          );
        }
      }
      // Return estimated gold price if API fails
      return GoldPrice(
        pricePerOunce: 2650.0,
        pricePerGram: 85.2,
        currency: 'USD',
        timestamp: DateTime.now(),
      );
    } catch (e) {
      print('Error fetching gold price: $e');
      // Return estimated price on error
      return GoldPrice(
        pricePerOunce: 2650.0,
        pricePerGram: 85.2,
        currency: 'USD',
        timestamp: DateTime.now(),
      );
    }
  }
}
