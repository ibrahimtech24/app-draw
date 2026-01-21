/// Data model for currency and gold rates
class SmartTraderData {
  final double usdToIqd; // 100 USD = X IQD
  final double eurToUsd; // 100 EUR = X USD
  final double gbpToUsd; // 100 GBP = X USD
  final double usdToTry; // 100 USD = X TRY
  final double usdToIrr; // 100 USD = X IRR (Toman)
  final double goldOunceUsd; // 1 ounce gold = X USD
  final double gold18Iqd; // 1 misqal 18k = X IQD
  final double gold21Iqd; // 1 misqal 21k = X IQD
  final double gold24Iqd; // 1 misqal 24k = X IQD
  final double silverOunceUsd; // 1 ounce silver = X USD
  final double oilTexasUsd; // 1 barrel Texas = X USD
  final double oilBrentUsd; // 1 barrel Brent = X USD
  final String lastUpdate;

  SmartTraderData({
    required this.usdToIqd,
    required this.eurToUsd,
    required this.gbpToUsd,
    required this.usdToTry,
    required this.usdToIrr,
    required this.goldOunceUsd,
    required this.gold18Iqd,
    required this.gold21Iqd,
    required this.gold24Iqd,
    required this.silverOunceUsd,
    required this.oilTexasUsd,
    required this.oilBrentUsd,
    required this.lastUpdate,
  });

  // Default/fallback values
  factory SmartTraderData.defaultValues() {
    return SmartTraderData(
      usdToIqd: 148600,
      eurToUsd: 117.25,
      gbpToUsd: 134.65,
      usdToTry: 4327,
      usdToIrr: 13600000,
      goldOunceUsd: 4732,
      gold18Iqd: 855000,
      gold21Iqd: 998000,
      gold24Iqd: 1141000,
      silverOunceUsd: 93.62,
      oilTexasUsd: 60.43,
      oilBrentUsd: 65.9,
      lastUpdate: 'نوێکراوە',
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

// Currency data with flags and names in Kurdish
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
  'GBP': CurrencyInfo(code: 'GBP', name: 'پاوەن', flag: '🇬🇧', symbol: '£'),
  'TRY': CurrencyInfo(
    code: 'TRY',
    name: 'لیرەی تورکی',
    flag: '🇹🇷',
    symbol: '₺',
  ),
  'IRR': CurrencyInfo(
    code: 'IRR',
    name: 'تمەنی ئێرانی',
    flag: '🇮🇷',
    symbol: '﷼',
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
  'KWD': CurrencyInfo(
    code: 'KWD',
    name: 'دیناری کوەیت',
    flag: '🇰🇼',
    symbol: 'د.ك',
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
};
