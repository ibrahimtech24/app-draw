import 'package:flutter/material.dart';

class ChartsPage extends StatefulWidget {
  const ChartsPage({super.key});

  @override
  State<ChartsPage> createState() => _ChartsPageState();
}

class _ChartsPageState extends State<ChartsPage> {
  String _selectedCurrency = 'USD';
  String _selectedPeriod = '7d';

  // Sample data for demonstration
  final List<Map<String, dynamic>> _currencies = [
    {'code': 'USD', 'name': 'دۆلار', 'icon': '🇺🇸'},
    {'code': 'EUR', 'name': 'یۆرۆ', 'icon': '🇪🇺'},
    {'code': 'GBP', 'name': 'پاوند', 'icon': '🇬🇧'},
    {'code': 'TRY', 'name': 'لیرە', 'icon': '🇹🇷'},
    {'code': 'AED', 'name': 'دیرهەم', 'icon': '🇦🇪'},
  ];

  final List<Map<String, String>> _periods = [
    {'id': '1d', 'name': '١ ڕۆژ'},
    {'id': '7d', 'name': '٧ ڕۆژ'},
    {'id': '1m', 'name': '١ مانگ'},
    {'id': '3m', 'name': '٣ مانگ'},
    {'id': '1y', 'name': '١ ساڵ'},
  ];

  // Sample price history data
  List<double> _getPriceData() {
    switch (_selectedCurrency) {
      case 'USD':
        return [1450, 1455, 1448, 1460, 1465, 1458, 1470];
      case 'EUR':
        return [1580, 1575, 1590, 1585, 1595, 1600, 1610];
      case 'GBP':
        return [1850, 1845, 1860, 1855, 1870, 1865, 1880];
      case 'TRY':
        return [45, 44.5, 45.2, 44.8, 45.5, 45.1, 45.8];
      case 'AED':
        return [395, 396, 394, 397, 398, 396, 399];
      default:
        return [100, 102, 101, 103, 105, 104, 106];
    }
  }

  @override
  Widget build(BuildContext context) {
    final priceData = _getPriceData();
    final maxPrice = priceData.reduce((a, b) => a > b ? a : b);
    final minPrice = priceData.reduce((a, b) => a < b ? a : b);
    final currentPrice = priceData.last;
    final previousPrice = priceData[priceData.length - 2];
    final change = currentPrice - previousPrice;
    final changePercent = (change / previousPrice * 100);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1a1a2e), Color(0xFF16213e), Color(0xFF0f3460)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    _buildCurrencySelector(),
                    const SizedBox(height: 16),
                    _buildPriceCard(currentPrice, change, changePercent),
                    const SizedBox(height: 16),
                    _buildPeriodSelector(),
                    const SizedBox(height: 16),
                    _buildChart(priceData, maxPrice, minPrice),
                    const SizedBox(height: 16),
                    _buildStatsCard(priceData, maxPrice, minPrice),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Text('◀️', style: TextStyle(fontSize: 24)),
          ),
          const SizedBox(width: 12),
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.green, Colors.teal],
              ),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Center(
              child: Text('📈', style: TextStyle(fontSize: 28)),
            ),
          ),
          const SizedBox(width: 12),
          const Text(
            'نموودارەکان',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrencySelector() {
    return SizedBox(
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _currencies.length,
        itemBuilder: (context, index) {
          final currency = _currencies[index];
          final isSelected = currency['code'] == _selectedCurrency;
          return GestureDetector(
            onTap: () => setState(() => _selectedCurrency = currency['code']),
            child: Container(
              width: 80,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                gradient: isSelected
                    ? const LinearGradient(
                        colors: [Colors.amber, Colors.orange],
                      )
                    : null,
                color: isSelected ? null : Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected
                      ? Colors.amber
                      : Colors.white.withOpacity(0.2),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(currency['icon'], style: const TextStyle(fontSize: 28)),
                  const SizedBox(height: 4),
                  Text(
                    currency['code'],
                    style: TextStyle(
                      color: isSelected ? Colors.black : Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPriceCard(double price, double change, double changePercent) {
    final isPositive = change >= 0;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isPositive
              ? [Colors.green.withOpacity(0.2), Colors.green.withOpacity(0.1)]
              : [Colors.red.withOpacity(0.2), Colors.red.withOpacity(0.1)],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isPositive
              ? Colors.green.withOpacity(0.3)
              : Colors.red.withOpacity(0.3),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'نرخی ئێستا',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${price.toStringAsFixed(0)} IQD',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: isPositive ? Colors.green : Colors.red,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Text(
                  isPositive ? '📈' : '📉',
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(width: 6),
                Text(
                  '${isPositive ? '+' : ''}${changePercent.toStringAsFixed(2)}%',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPeriodSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: _periods.map((period) {
        final isSelected = period['id'] == _selectedPeriod;
        return GestureDetector(
          onTap: () => setState(() => _selectedPeriod = period['id']!),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? Colors.amber : Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              period['name']!,
              style: TextStyle(
                color: isSelected ? Colors.black : Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildChart(List<double> data, double max, double min) {
    return Container(
      height: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: CustomPaint(
        size: const Size(double.infinity, 168),
        painter: ChartPainter(data: data, maxValue: max, minValue: min),
      ),
    );
  }

  Widget _buildStatsCard(List<double> data, double max, double min) {
    final avg = data.reduce((a, b) => a + b) / data.length;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '📊 ئامارەکان',
            style: TextStyle(
              color: Colors.amber,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildStatItem(
                  'بەرزترین',
                  max.toStringAsFixed(0),
                  '⬆️',
                  Colors.green,
                ),
              ),
              Expanded(
                child: _buildStatItem(
                  'نزمترین',
                  min.toStringAsFixed(0),
                  '⬇️',
                  Colors.red,
                ),
              ),
              Expanded(
                child: _buildStatItem(
                  'ناوەند',
                  avg.toStringAsFixed(0),
                  '➡️',
                  Colors.amber,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, String icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(icon, style: const TextStyle(fontSize: 20)),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.6),
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

class ChartPainter extends CustomPainter {
  final List<double> data;
  final double maxValue;
  final double minValue;

  ChartPainter({
    required this.data,
    required this.maxValue,
    required this.minValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    final paint = Paint()
      ..color = Colors.amber
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Colors.amber.withOpacity(0.3), Colors.amber.withOpacity(0.0)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final dotPaint = Paint()
      ..color = Colors.amber
      ..style = PaintingStyle.fill;

    final range = maxValue - minValue;
    final stepX = size.width / (data.length - 1);

    final path = Path();
    final fillPath = Path();

    for (int i = 0; i < data.length; i++) {
      final x = i * stepX;
      final y =
          size.height -
          ((data[i] - minValue) / range * size.height * 0.8) -
          size.height * 0.1;

      if (i == 0) {
        path.moveTo(x, y);
        fillPath.moveTo(x, size.height);
        fillPath.lineTo(x, y);
      } else {
        path.lineTo(x, y);
        fillPath.lineTo(x, y);
      }
    }

    fillPath.lineTo(size.width, size.height);
    fillPath.close();

    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, paint);

    // Draw dots
    for (int i = 0; i < data.length; i++) {
      final x = i * stepX;
      final y =
          size.height -
          ((data[i] - minValue) / range * size.height * 0.8) -
          size.height * 0.1;
      canvas.drawCircle(Offset(x, y), 5, dotPaint);
      canvas.drawCircle(
        Offset(x, y),
        3,
        Paint()..color = const Color(0xFF1a1a2e),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
