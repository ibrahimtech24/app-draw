import 'package:api_course/Model/smart_trader_model.dart';
import 'package:api_course/widgets/currency_helpers.dart';

// Extension methods for CurrencyHomePage
extension CurrencyHomePageMethods on dynamic {
  // Get currency rate based on name
  static double getCurrencyRate(String currencyName, SmartTraderData? data) {
    return CurrencyHelpers.getCurrencyRate(currencyName, data);
  }

  // Get filter name for display
  static String getFilterName(String filter) {
    switch (filter) {
      case 'favorites':
        return 'دڵخوازەکان';
      case 'trending_up':
        return 'بەرزبونەوە';
      case 'trending_down':
        return 'نزمبونەوە';
      case 'stable':
        return 'جێگیر';
      default:
        return 'هەموو';
    }
  }
}
