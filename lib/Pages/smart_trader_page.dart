import 'dart:async';

import 'package:api_course/Model/smart_trader_model.dart';
import 'package:api_course/Service/smart_trader_service.dart';
import 'package:api_course/widgets/modern_currency_converter.dart';
import 'package:api_course/widgets/modern_search_bar.dart';
import 'package:api_course/widgets/page_methods.dart';
import 'package:flutter/material.dart';

class CurrencyHomePage extends StatefulWidget {
  const CurrencyHomePage({super.key});

  @override
  State<CurrencyHomePage> createState() => _CurrencyHomePageState();
}

class _CurrencyHomePageState extends State<CurrencyHomePage>
    with SingleTickerProviderStateMixin {
  final SmartTraderService _service = SmartTraderService();
  SmartTraderData? _data;
  bool _isLoading = true;
  Timer? _timer;
  late TabController _tabController;

  // Search & Filter
  String _currentFilter = 'all';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _fetchData();
    // Auto refresh every 60 seconds
    _timer = Timer.periodic(const Duration(seconds: 60), (timer) {
      _fetchData();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _fetchData() async {
    setState(() => _isLoading = true);
    final data = await _service.fetchData();
    setState(() {
      _data = data;
      _isLoading = false;
    });
  }

  String _formatNumber(double number) {
    if (number >= 1000) {
      return number
          .toStringAsFixed(0)
          .replaceAllMapped(
            RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
            (Match m) => '${m[1]},',
          );
    }
    return number.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0F0F23),
              Color(0xFF1A1A2E),
              Color(0xFF16213E),
              Color(0xFF0F3460),
            ],
            stops: [0.0, 0.3, 0.7, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildModernHeader(),
              const SizedBox(height: 12),
              _buildModernTabBar(),
              const SizedBox(height: 16),
              Expanded(
                child: _isLoading
                    ? _buildLoadingState()
                    : TabBarView(
                        controller: _tabController,
                        children: [
                          _buildCurrencyTab(),
                          _buildGoldTab(),
                          _buildOilTab(),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildModernHeader() {
    return Container(
      margin: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.amber.withOpacity(0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: const Text('💰', style: TextStyle(fontSize: 30)),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'نرخی دراو',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: 0.5,
                      ),
                    ),
                    Text(
                      'Kurdistan Exchange',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF64FFDA),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.2),
                    width: 1,
                  ),
                ),
                child: IconButton(
                  onPressed: _fetchData,
                  icon: Text(
                    _isLoading ? '⏳' : '🔄',
                    style: const TextStyle(fontSize: 24),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.3),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color: Colors.white.withOpacity(0.1),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: _isLoading ? Colors.orange : const Color(0xFF00E676),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: _isLoading
                            ? Colors.orange
                            : const Color(0xFF00E676),
                        blurRadius: 8,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                const Text('⏰', style: TextStyle(fontSize: 14)),
                const SizedBox(width: 8),
                Text(
                  _isLoading
                      ? 'دەنوێکرێتەوە...'
                      : 'دوایین نوێکردنەوە: ${_data?.lastUpdate ?? '...'}',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
              ),
              borderRadius: BorderRadius.circular(40),
              boxShadow: [
                BoxShadow(
                  color: Colors.amber.withOpacity(0.3),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: const Padding(
              padding: EdgeInsets.all(20),
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 3,
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'داتا دەهێنرێتەوە...',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'تکایە چاوەڕێ بە',
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.amber.withOpacity(0.4),
              blurRadius: 15,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        labelColor: Colors.black,
        unselectedLabelColor: Colors.white.withOpacity(0.7),
        labelStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
        unselectedLabelStyle: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
        tabs: const [
          Tab(
            icon: Text('💵', style: TextStyle(fontSize: 18)),
            text: 'دراو',
            height: 60,
          ),
          Tab(
            icon: Text('⭐', style: TextStyle(fontSize: 18)),
            text: 'ئاڵتون',
            height: 60,
          ),
          Tab(
            icon: Text('🔥', style: TextStyle(fontSize: 18)),
            text: 'نەوت',
            height: 60,
          ),
        ],
      ),
    );
  }

  Widget _buildCurrencyTab() {
    if (_data == null) {
      return const Center(
        child: Text('هیچ داتایەک نییە', style: TextStyle(color: Colors.white)),
      );
    }

    return RefreshIndicator(
      onRefresh: _fetchData,
      color: Colors.amber,
      child: Column(
        children: [
          // Search Bar
          ModernSearchBar(
            hintText: 'گەڕان بەدوای دراوەکان...',
            onChanged: (query) {
              // Search functionality - can be implemented later
            },
            onFilter: () {
              showDialog(
                context: context,
                builder: (context) => CurrencyFilterDialog(
                  onFilterApplied: (filter) {
                    setState(() {
                      _currentFilter = filter;
                    });
                  },
                ),
              );
            },
          ),

          // Currency List
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Main USD Card
                _buildMainCard(),
                const SizedBox(height: 20),
                // Currency List Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      '📊 نرخی دراوەکان',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (_currentFilter != 'all')
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.amber.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          CurrencyHomePageMethods.getFilterName(_currentFilter),
                          style: const TextStyle(
                            color: Colors.amber,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                _buildCurrencyRow(
                  '🇺🇸',
                  'دۆلاری ئەمریکی',
                  '100 \$',
                  '${_formatNumber(_data!.usdToIqd)} د.ع',
                ),
                _buildCurrencyRow(
                  '🇪🇺',
                  'یۆرۆ',
                  '100 €',
                  '${_formatNumber(_data!.eurToUsd)} \$',
                ),
                _buildCurrencyRow(
                  '🇬🇧',
                  'پاوەن',
                  '100 £',
                  '${_formatNumber(_data!.gbpToUsd)} \$',
                ),
                _buildCurrencyRow(
                  '🇹🇷',
                  'لیرەی تورکی',
                  '100 \$',
                  '${_formatNumber(_data!.usdToTry)} ₺',
                ),
                _buildCurrencyRow(
                  '🇮🇷',
                  'تمەنی ئێرانی',
                  '100 \$',
                  '${_formatNumber(_data!.usdToIrr)} ﷼',
                ),
                const SizedBox(height: 20),
                _buildConverterSection(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.amber.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Text('🇺🇸', style: TextStyle(fontSize: 45)),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'دۆلاری ئەمریکی',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      Text(
                        'USD / IQD',
                        style: TextStyle(fontSize: 14, color: Colors.black54),
                      ),
                    ],
                  ),
                ],
              ),
              const Text('🇮🇶', style: TextStyle(fontSize: 45)),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  '100 \$',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(width: 16),
                const Text(
                  '⇄',
                  style: TextStyle(fontSize: 28, color: Colors.black54),
                ),
                const SizedBox(width: 16),
                Text(
                  '${_formatNumber(_data?.usdToIqd ?? 148600)} د.ع',
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrencyRow(String flag, String name, String from, String to) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(flag, style: const TextStyle(fontSize: 24)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  from,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.amber, Colors.orange],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              to,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConverterSection() {
    return ModernCurrencyConverter(data: _data!);
  }

  Widget _buildGoldTab() {
    if (_data == null) {
      return const Center(
        child: Text('هیچ داتایەک نییە', style: TextStyle(color: Colors.white)),
      );
    }

    return RefreshIndicator(
      onRefresh: _fetchData,
      color: Colors.amber,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Gold Price Header Card
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFFD700), Color(0xFFDAA520)],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.amber.withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              children: [
                const Text('🥇', style: TextStyle(fontSize: 50)),
                const SizedBox(height: 12),
                const Text(
                  'نرخی ئاڵتون',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '1 ئۆنس = ${_formatNumber(_data!.goldOunceUsd)} \$',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // Gold Karats
          const Text(
            '🏅 نرخی ئاڵتون بەپێی مسقال',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          _buildGoldRow('عەیارە 24', _data!.gold24Iqd),
          _buildGoldRow('عەیارە 21', _data!.gold21Iqd),
          _buildGoldRow('عەیارە 18', _data!.gold18Iqd),
          const SizedBox(height: 20),
          // Silver
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(0.2)),
            ),
            child: Row(
              children: [
                const Text('🥈', style: TextStyle(fontSize: 40)),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'نرخی زیو',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        '1 ئۆنس',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ),
                ),
                Text(
                  '${_formatNumber(_data!.silverOunceUsd)} \$',
                  style: const TextStyle(
                    color: Colors.amber,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGoldRow(String karat, double priceIqd) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Text('🏅', style: TextStyle(fontSize: 28)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ئاڵتونی $karat',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  '1 مسقال',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
          Text(
            '${_formatNumber(priceIqd)} د.ع',
            style: const TextStyle(
              color: Colors.amber,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOilTab() {
    if (_data == null) {
      return const Center(
        child: Text('هیچ داتایەک نییە', style: TextStyle(color: Colors.white)),
      );
    }

    return RefreshIndicator(
      onRefresh: _fetchData,
      color: Colors.amber,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Oil Header
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.grey.shade800, Colors.grey.shade900],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              children: const [
                Text('🛢️', style: TextStyle(fontSize: 50)),
                SizedBox(height: 12),
                Text(
                  'نرخی نەوت',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'بەپێی بەرمیل',
                  style: TextStyle(fontSize: 14, color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // Oil Types
          _buildOilRow('🇺🇸', 'نەوتی خاوی تەکساس (WTI)', _data!.oilTexasUsd),
          _buildOilRow('🇬🇧', 'نەوتی خاوی برێنت', _data!.oilBrentUsd),
          const SizedBox(height: 20),
          // Info Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blue.withOpacity(0.3)),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline, color: Colors.blue.shade300),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'نرخەکان لە سەرچاوە رەسمیەکان وەردەگیرێن',
                    style: TextStyle(color: Colors.blue.shade200, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOilRow(String flag, String name, double priceUsd) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Text(flag, style: const TextStyle(fontSize: 32)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  '1 بەرمیل',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
          Text(
            '${_formatNumber(priceUsd)} \$',
            style: const TextStyle(
              color: Colors.amber,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

// Currency Converter Widget
class CurrencyConverter extends StatefulWidget {
  final SmartTraderData data;

  const CurrencyConverter({super.key, required this.data});

  @override
  State<CurrencyConverter> createState() => _CurrencyConverterState();
}

class _CurrencyConverterState extends State<CurrencyConverter> {
  final TextEditingController _controller = TextEditingController();
  String _fromCurrency = 'USD';
  String _toCurrency = 'IQD';
  double _result = 0;

  final List<Map<String, String>> _currencies = [
    {'code': 'USD', 'name': 'دۆلار', 'flag': '🇺🇸'},
    {'code': 'IQD', 'name': 'دینار', 'flag': '🇮🇶'},
    {'code': 'EUR', 'name': 'یۆرۆ', 'flag': '🇪🇺'},
    {'code': 'GBP', 'name': 'پاوەن', 'flag': '🇬🇧'},
    {'code': 'TRY', 'name': 'لیرە', 'flag': '🇹🇷'},
  ];

  void _convert() {
    final amount = double.tryParse(_controller.text) ?? 0;
    double rate = 1;

    // Get rate based on currency pair
    if (_fromCurrency == 'USD' && _toCurrency == 'IQD') {
      rate = widget.data.usdToIqd / 100;
    } else if (_fromCurrency == 'IQD' && _toCurrency == 'USD') {
      rate = 100 / widget.data.usdToIqd;
    } else if (_fromCurrency == 'EUR' && _toCurrency == 'USD') {
      rate = widget.data.eurToUsd / 100;
    } else if (_fromCurrency == 'USD' && _toCurrency == 'EUR') {
      rate = 100 / widget.data.eurToUsd;
    } else if (_fromCurrency == 'GBP' && _toCurrency == 'USD') {
      rate = widget.data.gbpToUsd / 100;
    } else if (_fromCurrency == 'USD' && _toCurrency == 'GBP') {
      rate = 100 / widget.data.gbpToUsd;
    } else if (_fromCurrency == 'USD' && _toCurrency == 'TRY') {
      rate = widget.data.usdToTry / 100;
    } else if (_fromCurrency == 'TRY' && _toCurrency == 'USD') {
      rate = 100 / widget.data.usdToTry;
    } else if (_fromCurrency == 'EUR' && _toCurrency == 'IQD') {
      rate = (widget.data.eurToUsd / 100) * (widget.data.usdToIqd / 100);
    } else if (_fromCurrency == 'GBP' && _toCurrency == 'IQD') {
      rate = (widget.data.gbpToUsd / 100) * (widget.data.usdToIqd / 100);
    }

    setState(() {
      _result = amount * rate;
    });
  }

  void _swap() {
    setState(() {
      final temp = _fromCurrency;
      _fromCurrency = _toCurrency;
      _toCurrency = temp;
      _convert();
    });
  }

  String _formatNumber(double number) {
    if (number >= 1000) {
      return number
          .toStringAsFixed(0)
          .replaceAllMapped(
            RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
            (Match m) => '${m[1]},',
          );
    }
    return number.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '🔄 گۆڕینەوەی دراو',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _controller,
          keyboardType: TextInputType.number,
          style: const TextStyle(color: Colors.white, fontSize: 20),
          decoration: InputDecoration(
            hintText: 'بڕ داخڵ بکە',
            hintStyle: const TextStyle(color: Colors.white38),
            filled: true,
            fillColor: Colors.white.withOpacity(0.1),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            prefixIcon: const Icon(Icons.money, color: Colors.amber),
          ),
          onChanged: (value) => _convert(),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildDropdown(_fromCurrency, (v) {
                setState(() => _fromCurrency = v!);
                _convert();
              }),
            ),
            IconButton(
              onPressed: _swap,
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: const Icon(Icons.swap_horiz, color: Colors.black),
              ),
            ),
            Expanded(
              child: _buildDropdown(_toCurrency, (v) {
                setState(() => _toCurrency = v!);
                _convert();
              }),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              const Text('ئەنجام', style: TextStyle(color: Colors.black54)),
              const SizedBox(height: 4),
              Text(
                '${_formatNumber(_result)} $_toCurrency',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDropdown(String value, ValueChanged<String?> onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          dropdownColor: const Color(0xFF1a1a2e),
          style: const TextStyle(color: Colors.white),
          isExpanded: true,
          items: _currencies.map((c) {
            return DropdownMenuItem(
              value: c['code'],
              child: Row(
                children: [
                  Text(c['flag']!, style: const TextStyle(fontSize: 20)),
                  const SizedBox(width: 8),
                  Text('${c['code']} - ${c['name']}'),
                ],
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
