import 'package:api_course/Model/smart_trader_model.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class SmartTraderService {
  static const String _url = 'https://smarttraderiraq.com/currency';
  // CORS proxy for web - use in development only
  static const String _corsProxy = 'https://corsproxy.io/?';

  Future<SmartTraderData> fetchData() async {
    try {
      // Use CORS proxy for web platform
      final targetUrl = kIsWeb ? '$_corsProxy$_url' : _url;
      final response = await http.get(Uri.parse(targetUrl));

      if (response.statusCode == 200) {
        final html = response.body;
        return _parseHtml(html);
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error fetching currency data: $e');
      }
    }
    return SmartTraderData.defaultValues();
  }

  SmartTraderData _parseHtml(String html) {
    try {
      // Parse USD to IQD (100 $ = X دینار)
      double usdToIqd =
          _extractNumber(
            html,
            r'100\s*\$\s*دۆلاری ئەمەریکی.*?([0-9,]+)\s*دیناری عێراقی',
          ) ??
          148600;

      // Parse EUR to USD (100 € = X $)
      double eurToUsd =
          _extractNumber(html, r'100\s*€\s*یۆرۆ.*?([0-9,.]+)\s*\$') ?? 117.25;

      // Parse GBP to USD (100 £ = X $)
      double gbpToUsd =
          _extractNumber(html, r'100\s*£\s*پاوەن.*?([0-9,.]+)\s*\$') ?? 134.65;

      // Parse USD to TRY (100 $ = X لیرە)
      double usdToTry =
          _extractNumber(html, r'100\s*\$\s*دۆلاری ئەمەریکی.*?([0-9,]+)\s*₺') ??
          4327;

      // Parse USD to IRR (100 $ = X تمەن)
      double usdToIrr =
          _extractNumber(
            html,
            r'100\s*\$\s*دۆلاری ئەمەریکی.*?([0-9,]+)\s*تمەنی ئێرانی',
          ) ??
          13600000;

      // Parse Gold ounce price
      double goldOunceUsd =
          _extractNumber(html, r'1\s*ئۆنسەی ئاڵتون.*?([0-9,]+)\s*\$') ?? 4732;

      // Parse Gold 18k misqal price
      double gold18Iqd =
          _extractNumber(
            html,
            r'1\s*مسقال ئالتونی عەیارە 18.*?([0-9,]+)\s*دیناری',
          ) ??
          855000;

      // Parse Gold 21k misqal price
      double gold21Iqd =
          _extractNumber(
            html,
            r'1\s*مسقال ئالتونی عەیارە 21.*?([0-9,]+)\s*دیناری',
          ) ??
          998000;

      // Parse Gold 24k misqal price
      double gold24Iqd =
          _extractNumber(
            html,
            r'1\s*مسقال ئالتونی عەیارە 24.*?([0-9,]+)\s*دیناری',
          ) ??
          1141000;

      // Parse Silver ounce price
      double silverOunceUsd =
          _extractNumber(html, r'1\s*ئۆنسەی زیو.*?([0-9,.]+)\s*\$') ?? 93.62;

      // Parse Oil Texas price
      double oilTexasUsd =
          _extractNumber(html, r'نەوتی خاوی \(تەکساس\).*?([0-9,.]+)\s*\$') ??
          60.43;

      // Parse Oil Brent price
      double oilBrentUsd =
          _extractNumber(html, r'نەوتی خاوی \(برێنت\).*?([0-9,.]+)\s*\$') ??
          65.9;

      // Extract date
      String lastUpdate = _extractDate(html) ?? 'نوێکراوە';

      return SmartTraderData(
        usdToIqd: usdToIqd,
        eurToUsd: eurToUsd,
        gbpToUsd: gbpToUsd,
        usdToTry: usdToTry,
        usdToIrr: usdToIrr,
        goldOunceUsd: goldOunceUsd,
        gold18Iqd: gold18Iqd,
        gold21Iqd: gold21Iqd,
        gold24Iqd: gold24Iqd,
        silverOunceUsd: silverOunceUsd,
        oilTexasUsd: oilTexasUsd,
        oilBrentUsd: oilBrentUsd,
        lastUpdate: lastUpdate,
      );
    } catch (e) {
      print('Error parsing HTML: $e');
      return SmartTraderData.defaultValues();
    }
  }

  double? _extractNumber(String html, String pattern) {
    try {
      final regex = RegExp(pattern, multiLine: true, dotAll: true);
      final match = regex.firstMatch(html);
      if (match != null && match.groupCount >= 1) {
        String numStr = match.group(1)!.replaceAll(',', '').replaceAll(' ', '');
        return double.tryParse(numStr);
      }
    } catch (e) {
      print('Error extracting number with pattern $pattern: $e');
    }
    return null;
  }

  String? _extractDate(String html) {
    try {
      final regex = RegExp(r'(\d{2}/\d{2}/\d{4})');
      final match = regex.firstMatch(html);
      if (match != null) {
        return match.group(1);
      }
    } catch (e) {
      print('Error extracting date: $e');
    }
    return null;
  }
}
