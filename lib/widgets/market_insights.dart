import 'package:flutter/material.dart';

class MarketInsights extends StatelessWidget {
  final String currencyName;
  final double currentRate;
  final double previousRate;
  final String? analysisText;

  const MarketInsights({
    super.key,
    required this.currencyName,
    required this.currentRate,
    required this.previousRate,
    this.analysisText,
  });

  String _getInsightText() {
    final difference = currentRate - previousRate;
    final percentageChange = previousRate != 0
        ? (difference / previousRate) * 100
        : 0.0;

    if (percentageChange.abs() < 0.1) {
      return '$currencyName لە ڕێژەیەکی جێگرتوودایە. گۆڕانکاری کەم لە بازاڕدا.';
    } else if (percentageChange > 2) {
      return '$currencyName بەرزبونەوەیەکی بەهێزی هەیە! ئەمە دەتوانێت نیشانەی پەرەسەندنی ئابووری بێت.';
    } else if (percentageChange < -2) {
      return '$currencyName نزمبونەوەیەکی بەهێزی هەیە. ئاگاداربە لە کڕینی ئەم کاتە.';
    } else if (percentageChange > 0) {
      return '$currencyName بەرزبونەوەیەکی کەمی هەیە. ئاراستە ئەرێنییە.';
    } else {
      return '$currencyName نزمبونەوەیەکی کەمی هەیە. پشکنین پێویستە.';
    }
  }

  IconData _getInsightIcon() {
    final percentageChange = previousRate != 0
        ? ((currentRate - previousRate) / previousRate) * 100
        : 0.0;

    if (percentageChange.abs() < 0.1) {
      return Icons.trending_flat;
    } else if (percentageChange > 2) {
      return Icons.trending_up;
    } else if (percentageChange < -2) {
      return Icons.trending_down;
    } else if (percentageChange > 0) {
      return Icons.arrow_upward;
    } else {
      return Icons.arrow_downward;
    }
  }

  Color _getInsightColor() {
    final percentageChange = previousRate != 0
        ? ((currentRate - previousRate) / previousRate) * 100
        : 0.0;

    if (percentageChange.abs() < 0.1) {
      return Colors.grey;
    } else if (percentageChange > 0) {
      return Colors.green;
    } else {
      return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.black.withOpacity(0.3),
            Colors.black.withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.amber.withOpacity(0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: _getInsightColor().withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  _getInsightIcon(),
                  color: _getInsightColor(),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'شیکردنەوەی بازاڕ',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.amber.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'AI',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.amber,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Text(
            analysisText ?? _getInsightText(),
            style: const TextStyle(
              fontSize: 14,
              color: Colors.white70,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              Icon(Icons.lightbulb, size: 16, color: Colors.amber),
              const SizedBox(width: 6),
              Text(
                'ئامۆژگاری: ',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.amber,
                ),
              ),
              Expanded(
                child: Text(
                  _getAdviceText(),
                  style: const TextStyle(fontSize: 12, color: Colors.white60),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _getAdviceText() {
    final percentageChange = previousRate != 0
        ? ((currentRate - previousRate) / previousRate) * 100
        : 0.0;

    if (percentageChange > 2) {
      return 'کاتی گونجاو بۆ فرۆشتن دەتوانێت بێت.';
    } else if (percentageChange < -2) {
      return 'دەرفەتی کڕین لەوانەیە هەبێت.';
    } else if (percentageChange.abs() < 0.1) {
      return 'چاوەڕوانی گۆڕانکاری بکە.';
    } else {
      return 'پشکنینی زیاتر پێویستە پێش بریارداری.';
    }
  }
}
