import 'dart:async';

import 'package:api_course/Model/currency_model.dart';
import 'package:api_course/Service/currency_service.dart';
import 'package:flutter/material.dart';

class CurrencyHomePage extends StatefulWidget {
  const CurrencyHomePage({super.key});

  @override
  State<CurrencyHomePage> createState() => _CurrencyHomePageState();
}

class _CurrencyHomePageState extends State<CurrencyHomePage>
    with SingleTickerProviderStateMixin {
  final CurrencyService _currencyService = CurrencyService();
  CurrencyRates? _rates;
  GoldPrice? _goldPrice;
  bool _isLoading = true;
  String _lastUpdate = '';
  Timer? _timer;
  late TabController _tabController;

  // Selected currencies to display
  final List<String> _selectedCurrencies = [
    'IQD',
    'EUR',
    'GBP',
    'TRY',
    'SAR',
    'AED',
    'IRR',
    'KWD',
    'JOD',
    'EGP',
    'CNY',
    'JPY',
    'CAD',
    'AUD',
    'CHF',
    'RUB',
    'PKR',
    'SYP',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _fetchData();
    // Auto refresh every minute
    _timer = Timer.periodic(const Duration(minutes: 1), (timer) {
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

    final rates = await _currencyService.fetchExchangeRates();
    final gold = await _currencyService.fetchGoldPrice();

    setState(() {
      _rates = rates;
      _goldPrice = gold;
      _isLoading = false;
      _lastUpdate = _formatTime(DateTime.now());
    });
  }

  String _formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}:${time.second.toString().padLeft(2, '0')}';
  }

  String _formatNumber(double number) {
    if (number >= 1000) {
      return number
          .toStringAsFixed(2)
          .replaceAllMapped(
            RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
            (Match m) => '${m[1]},',
          );
    }
    return number.toStringAsFixed(4);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
              _buildTabBar(),
              Expanded(
                child: _isLoading
                    ? const Center(
                        child: CircularProgressIndicator(color: Colors.amber),
                      )
                    : TabBarView(
                        controller: _tabController,
                        children: [
                          _buildCurrencyTab(),
                          _buildGoldTab(),
                          _buildConverterTab(),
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
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '💰 نرخی دراو',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Currency Exchange Rates',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
              IconButton(
                onPressed: _fetchData,
                icon: const Icon(Icons.refresh, color: Colors.amber, size: 30),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.access_time, color: Colors.amber, size: 16),
                const SizedBox(width: 8),
                Text(
                  'دوایین نوێکردنەوە: $_lastUpdate',
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(25),
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          color: Colors.amber,
          borderRadius: BorderRadius.circular(25),
        ),
        labelColor: Colors.black,
        unselectedLabelColor: Colors.white70,
        labelStyle: const TextStyle(fontWeight: FontWeight.bold),
        tabs: const [
          Tab(text: '💵 دراو'),
          Tab(text: '🥇 زێڕ'),
          Tab(text: '🔄 گۆڕین'),
        ],
      ),
    );
  }

  Widget _buildCurrencyTab() {
    if (_rates == null) {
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
          // USD Card (Base)
          _buildMainCurrencyCard(),
          const SizedBox(height: 16),
          // Other currencies grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.5,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: _selectedCurrencies.length,
            itemBuilder: (context, index) {
              final code = _selectedCurrencies[index];
              final rate = _rates!.rates[code];
              if (rate == null) return const SizedBox();
              return _buildCurrencyCard(code, rate);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMainCurrencyCard() {
    final iqdRate = _rates!.rates['IQD'] ?? 1310.0;
    return Container(
      padding: const EdgeInsets.all(20),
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
                  const Text('🇺🇸', style: TextStyle(fontSize: 40)),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'دۆلاری ئەمریکی',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      Text(
                        'USD',
                        style: TextStyle(fontSize: 14, color: Colors.black54),
                      ),
                    ],
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    '\$100',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    '= ${_formatNumber(iqdRate * 100)} IQD',
                    style: const TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCurrencyCard(String code, double rate) {
    final info = currencyData[code];
    if (info == null) return const SizedBox();

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(info.flag, style: const TextStyle(fontSize: 24)),
              const SizedBox(width: 8),
              Text(
                code,
                style: const TextStyle(
                  color: Colors.amber,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            info.name,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            _formatNumber(rate),
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGoldTab() {
    final iqdRate = _rates?.rates['IQD'] ?? 1310.0;
    final goldPriceIQD = (_goldPrice?.pricePerGram ?? 85.2) * iqdRate;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Gold Price Card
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
                'نرخی زێڕ',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const Text(
                'Gold Price',
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),
              const SizedBox(height: 20),
              _buildGoldPriceRow(
                'نرخی هەر ئۆنس',
                '\$${_formatNumber(_goldPrice?.pricePerOunce ?? 2650.0)}',
              ),
              const Divider(color: Colors.black26),
              _buildGoldPriceRow(
                'نرخی هەر گرام (USD)',
                '\$${_formatNumber(_goldPrice?.pricePerGram ?? 85.2)}',
              ),
              const Divider(color: Colors.black26),
              _buildGoldPriceRow(
                'نرخی هەر گرام (IQD)',
                '${_formatNumber(goldPriceIQD)} د.ع',
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        // Gold Karats
        const Text(
          '🏅 نرخی زێڕ بەپێی عەیار',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        _buildGoldKaratCard('24K', 1.0),
        _buildGoldKaratCard('22K', 0.916),
        _buildGoldKaratCard('21K', 0.875),
        _buildGoldKaratCard('18K', 0.75),
        const SizedBox(height: 20),
        // Fuel Prices (Estimated)
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '⛽ نرخی سووتەمەنی (تەخمینی)',
                style: TextStyle(
                  color: Colors.amber,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              _buildFuelRow('بەنزین (Regular)', '750 IQD/L'),
              _buildFuelRow('بەنزین (Premium)', '850 IQD/L'),
              _buildFuelRow('گازوێل', '650 IQD/L'),
              _buildFuelRow('گاز (LPG)', '5,000 IQD/قەپ'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGoldPriceRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.black87, fontSize: 14),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGoldKaratCard(String karat, double purity) {
    final pricePerGram = (_goldPrice?.pricePerGram ?? 85.2) * purity;
    final iqdRate = _rates?.rates['IQD'] ?? 1310.0;
    final priceIQD = pricePerGram * iqdRate;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Text('🏅', style: TextStyle(fontSize: 24)),
              const SizedBox(width: 12),
              Text(
                'زێڕی $karat',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '\$${pricePerGram.toStringAsFixed(2)}/g',
                style: const TextStyle(color: Colors.amber, fontSize: 14),
              ),
              Text(
                '${_formatNumber(priceIQD)} IQD/g',
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFuelRow(String type, String price) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            type,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
          Text(
            price,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConverterTab() {
    return CurrencyConverterWidget(rates: _rates, currencyData: currencyData);
  }
}

class CurrencyConverterWidget extends StatefulWidget {
  final CurrencyRates? rates;
  final Map<String, CurrencyInfo> currencyData;

  const CurrencyConverterWidget({
    super.key,
    required this.rates,
    required this.currencyData,
  });

  @override
  State<CurrencyConverterWidget> createState() =>
      _CurrencyConverterWidgetState();
}

class _CurrencyConverterWidgetState extends State<CurrencyConverterWidget> {
  final TextEditingController _amountController = TextEditingController();
  String _fromCurrency = 'USD';
  String _toCurrency = 'IQD';
  double _result = 0;

  void _convert() {
    if (widget.rates == null) return;

    final amount = double.tryParse(_amountController.text) ?? 0;
    final fromRate = _fromCurrency == 'USD'
        ? 1.0
        : (widget.rates!.rates[_fromCurrency] ?? 1.0);
    final toRate = _toCurrency == 'USD'
        ? 1.0
        : (widget.rates!.rates[_toCurrency] ?? 1.0);

    setState(() {
      _result = (amount / fromRate) * toRate;
    });
  }

  void _swapCurrencies() {
    setState(() {
      final temp = _fromCurrency;
      _fromCurrency = _toCurrency;
      _toCurrency = temp;
      _convert();
    });
  }

  @override
  Widget build(BuildContext context) {
    final currencies = [
      'USD',
      ...widget.currencyData.keys.where((k) => k != 'USD'),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withOpacity(0.2)),
            ),
            child: Column(
              children: [
                const Text(
                  '🔄 گۆڕینەوەی دراو',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                // Amount Input
                TextField(
                  controller: _amountController,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(color: Colors.white, fontSize: 24),
                  decoration: InputDecoration(
                    labelText: 'بڕ',
                    labelStyle: const TextStyle(color: Colors.white70),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.1),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    prefixIcon: const Icon(
                      Icons.monetization_on,
                      color: Colors.amber,
                    ),
                  ),
                  onChanged: (value) => _convert(),
                ),
                const SizedBox(height: 16),
                // From Currency
                _buildCurrencyDropdown(
                  label: 'لە',
                  value: _fromCurrency,
                  currencies: currencies,
                  onChanged: (value) {
                    setState(() {
                      _fromCurrency = value!;
                      _convert();
                    });
                  },
                ),
                const SizedBox(height: 12),
                // Swap Button
                IconButton(
                  onPressed: _swapCurrencies,
                  icon: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: const Icon(
                      Icons.swap_vert,
                      color: Colors.black,
                      size: 24,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                // To Currency
                _buildCurrencyDropdown(
                  label: 'بۆ',
                  value: _toCurrency,
                  currencies: currencies,
                  onChanged: (value) {
                    setState(() {
                      _toCurrency = value!;
                      _convert();
                    });
                  },
                ),
                const SizedBox(height: 24),
                // Result
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'ئەنجام',
                        style: TextStyle(color: Colors.black54, fontSize: 14),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${_result.toStringAsFixed(2)} $_toCurrency',
                        style: const TextStyle(
                          color: Colors.black87,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrencyDropdown({
    required String label,
    required String value,
    required List<String> currencies,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonFormField<String>(
        initialValue: value,
        dropdownColor: const Color(0xFF1a1a2e),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70),
          border: InputBorder.none,
        ),
        style: const TextStyle(color: Colors.white),
        items: currencies.map((code) {
          final info = widget.currencyData[code];
          return DropdownMenuItem(
            value: code,
            child: Row(
              children: [
                Text(info?.flag ?? '🏳️', style: const TextStyle(fontSize: 20)),
                const SizedBox(width: 8),
                Text('$code - ${info?.name ?? code}'),
              ],
            ),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }
}
