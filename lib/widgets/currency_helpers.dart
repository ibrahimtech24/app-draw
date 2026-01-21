import 'package:api_course/Model/smart_trader_model.dart';
import 'package:api_course/widgets/favorites_manager.dart';
import 'package:flutter/foundation.dart';

class CurrencyHelpers {
  // Load favorites on app start
  static Future<void> loadFavorites() async {
    try {
      await FavoritesManager.loadFavorites();
    } catch (e) {
      if (kDebugMode) {
        print('Error loading favorites: $e');
      }
    }
  }

  // Get previous rate for trend comparison
  static double getPreviousRate(
    String currencyName,
    double currentRate,
    SmartTraderData? previousData,
  ) {
    if (previousData == null) return currentRate;

    switch (currencyName) {
      case 'دۆلار':
        return previousData.usdToIqd;
      case 'یۆرۆ':
        return previousData.eurToUsd;
      case 'پاوەند':
        return previousData.gbpToUsd;
      case 'تورکی':
        return previousData.usdToTry;
      default:
        return currentRate;
    }
  }

  // Get currency rate based on name
  static double getCurrencyRate(String currencyName, SmartTraderData? data) {
    if (data == null) return 0;

    switch (currencyName) {
      case 'دۆلار':
        return data.usdToIqd;
      case 'یۆرۆ':
        return data.eurToUsd;
      case 'پاوەند':
        return data.gbpToUsd;
      case 'تورکی':
        return data.usdToTry;
      default:
        return 0;
    }
  }

  // Format currency display
  static String formatCurrency(double amount) {
    if (amount >= 1000000) {
      return '${(amount / 1000000).toStringAsFixed(1)}M';
    } else if (amount >= 1000) {
      return '${(amount / 1000).toStringAsFixed(0)}K';
    }
    return amount.toStringAsFixed(0);
  }

  // Get currency code
  static String getCurrencyCode(String currencyName) {
    switch (currencyName) {
      case 'دۆلار':
        return 'USD';
      case 'یۆرۆ':
        return 'EUR';
      case 'پاوەند':
        return 'GBP';
      case 'تورکی':
        return 'TRY';
      default:
        return '';
    }
  }

  // Get currency flag emoji
  static String getCurrencyFlag(String currencyName) {
    switch (currencyName) {
      case 'دۆلار':
        return '🇺🇸';
      case 'یۆرۆ':
        return '🇪🇺';
      case 'پاوەند':
        return '🇬🇧';
      case 'تورکی':
        return '🇹🇷';
      default:
        return '💱';
    }
  }
}
