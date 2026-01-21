class CurrencyRates {
  final String base;
  final DateTime date;
  final Map<String, double> rates;

  CurrencyRates({required this.base, required this.date, required this.rates});

  factory CurrencyRates.fromJson(Map<String, dynamic> json) {
    Map<String, double> ratesMap = {};
    if (json['rates'] != null) {
      json['rates'].forEach((key, value) {
        ratesMap[key] = (value is int) ? value.toDouble() : value.toDouble();
      });
    }
    return CurrencyRates(
      base: json['base'] ?? 'USD',
      date: DateTime.tryParse(json['date'] ?? '') ?? DateTime.now(),
      rates: ratesMap,
    );
  }
}

class GoldPrice {
  final double pricePerOunce;
  final double pricePerGram;
  final String currency;
  final DateTime timestamp;

  GoldPrice({
    required this.pricePerOunce,
    required this.pricePerGram,
    required this.currency,
    required this.timestamp,
  });

  factory GoldPrice.fromJson(Map<String, dynamic> json) {
    double price = 0;
    if (json['price'] != null) {
      price = (json['price'] is int)
          ? json['price'].toDouble()
          : json['price'].toDouble();
    } else if (json['price_gram_24k'] != null) {
      price = json['price_gram_24k'].toDouble() * 31.1035;
    }
    return GoldPrice(
      pricePerOunce: price,
      pricePerGram: price / 31.1035,
      currency: json['currency'] ?? 'USD',
      timestamp: DateTime.now(),
    );
  }
}

class CurrencyInfo {
  final String code;
  final String name;
  final String flag;
  final String symbol;

  CurrencyInfo({
    required this.code,
    required this.name,
    required this.flag,
    required this.symbol,
  });
}

// Currency data with flags and names
final Map<String, CurrencyInfo> currencyData = {
  'USD': CurrencyInfo(
    code: 'USD',
    name: 'دۆلاری ئەمریکی',
    flag: '🇺🇸',
    symbol: '\$',
  ),
  'IQD': CurrencyInfo(
    code: 'IQD',
    name: 'دیناری عێراقی',
    flag: '🇮🇶',
    symbol: 'د.ع',
  ),
  'EUR': CurrencyInfo(code: 'EUR', name: 'یۆرۆ', flag: '🇪🇺', symbol: '€'),
  'GBP': CurrencyInfo(
    code: 'GBP',
    name: 'پاوەندی بەریتانی',
    flag: '🇬🇧',
    symbol: '£',
  ),
  'TRY': CurrencyInfo(
    code: 'TRY',
    name: 'لیرەی تورکی',
    flag: '🇹🇷',
    symbol: '₺',
  ),
  'SAR': CurrencyInfo(
    code: 'SAR',
    name: 'ریالی سعودی',
    flag: '🇸🇦',
    symbol: '﷼',
  ),
  'AED': CurrencyInfo(
    code: 'AED',
    name: 'دیرهەمی ئیمارات',
    flag: '🇦🇪',
    symbol: 'د.إ',
  ),
  'IRR': CurrencyInfo(
    code: 'IRR',
    name: 'ریالی ئێران',
    flag: '🇮🇷',
    symbol: '﷼',
  ),
  'KWD': CurrencyInfo(
    code: 'KWD',
    name: 'دیناری کوەیت',
    flag: '🇰🇼',
    symbol: 'د.ك',
  ),
  'JOD': CurrencyInfo(
    code: 'JOD',
    name: 'دیناری ئۆردن',
    flag: '🇯🇴',
    symbol: 'د.أ',
  ),
  'EGP': CurrencyInfo(
    code: 'EGP',
    name: 'پاوەندی میسر',
    flag: '🇪🇬',
    symbol: '£',
  ),
  'CNY': CurrencyInfo(
    code: 'CNY',
    name: 'یوانی چین',
    flag: '🇨🇳',
    symbol: '¥',
  ),
  'JPY': CurrencyInfo(
    code: 'JPY',
    name: 'یەنی ژاپۆن',
    flag: '🇯🇵',
    symbol: '¥',
  ),
  'INR': CurrencyInfo(
    code: 'INR',
    name: 'رۆپیەی هیندستان',
    flag: '🇮🇳',
    symbol: '₹',
  ),
  'CAD': CurrencyInfo(
    code: 'CAD',
    name: 'دۆلاری کەنەدا',
    flag: '🇨🇦',
    symbol: '\$',
  ),
  'AUD': CurrencyInfo(
    code: 'AUD',
    name: 'دۆلاری ئوسترالیا',
    flag: '🇦🇺',
    symbol: '\$',
  ),
  'CHF': CurrencyInfo(
    code: 'CHF',
    name: 'فرانکی سویسرا',
    flag: '🇨🇭',
    symbol: 'Fr',
  ),
  'RUB': CurrencyInfo(
    code: 'RUB',
    name: 'ڕووبڵی ڕووسیا',
    flag: '🇷🇺',
    symbol: '₽',
  ),
  'PKR': CurrencyInfo(
    code: 'PKR',
    name: 'رۆپیەی پاکستان',
    flag: '🇵🇰',
    symbol: '₨',
  ),
  'SYP': CurrencyInfo(
    code: 'SYP',
    name: 'لیرەی سووریا',
    flag: '🇸🇾',
    symbol: '£',
  ),
};
