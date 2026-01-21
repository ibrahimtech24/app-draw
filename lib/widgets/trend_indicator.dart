import 'package:flutter/material.dart';

class TrendIndicator extends StatelessWidget {
  final double currentRate;
  final double previousRate;
  final bool showPercentage;

  const TrendIndicator({
    super.key,
    required this.currentRate,
    required this.previousRate,
    this.showPercentage = true,
  });

  @override
  Widget build(BuildContext context) {
    final difference = currentRate - previousRate;
    final percentageChange = previousRate != 0
        ? (difference / previousRate) * 100
        : 0.0;

    final isPositive = difference > 0;

    if (difference == 0) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.grey.shade600,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.remove, size: 14, color: Colors.white),
            const SizedBox(width: 4),
            const Text(
              '0.00%',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isPositive ? Colors.green : Colors.red,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: (isPositive ? Colors.green : Colors.red).withOpacity(0.3),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isPositive ? Icons.trending_up : Icons.trending_down,
            size: 14,
            color: Colors.white,
          ),
          const SizedBox(width: 4),
          if (showPercentage)
            Text(
              '${percentageChange.abs().toStringAsFixed(2)}%',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            )
          else
            Text(
              difference.abs().toStringAsFixed(0),
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
        ],
      ),
    );
  }
}
