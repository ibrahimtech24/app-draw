import 'package:api_course/Model/smart_trader_model.dart';
import 'package:flutter/material.dart';

class ModernCurrencyConverter extends StatefulWidget {
  final SmartTraderData data;

  const ModernCurrencyConverter({super.key, required this.data});

  @override
  State<ModernCurrencyConverter> createState() =>
      _ModernCurrencyConverterState();
}

class _ModernCurrencyConverterState extends State<ModernCurrencyConverter> {
  final TextEditingController _amountController = TextEditingController();
  String _fromCurrency = 'USD';
  String _toCurrency = 'IQD';
  double _result = 0;
  bool _isConverting = false;

  final Map<String, String> _currencies = {
    'USD': 'دۆلاری ئەمریکی 🇺🇸',
    'IQD': 'دیناری عێراقی 🇮🇶',
    'EUR': 'یۆرۆ 🇪🇺',
    'GBP': 'پاوەن 🇬🇧',
    'TRY': 'لیرەی تورکی 🇹🇷',
    'IRR': 'تمەنی ئێرانی 🇮🇷',
  };

  @override
  void initState() {
    super.initState();
    _amountController.addListener(_onAmountChanged);
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _onAmountChanged() {
    if (_amountController.text.isNotEmpty) {
      _convertCurrency();
    } else {
      setState(() {
        _result = 0;
      });
    }
  }

  void _convertCurrency() {
    setState(() {
      _isConverting = true;
    });

    Future.delayed(const Duration(milliseconds: 300), () {
      double amount = double.tryParse(_amountController.text) ?? 0;

      if (_fromCurrency == 'USD' && _toCurrency == 'IQD') {
        _result = (amount * widget.data.usdToIqd) / 100;
      } else if (_fromCurrency == 'IQD' && _toCurrency == 'USD') {
        _result = (amount * 100) / widget.data.usdToIqd;
      } else if (_fromCurrency == 'EUR' && _toCurrency == 'USD') {
        _result = (amount * widget.data.eurToUsd) / 100;
      } else if (_fromCurrency == 'GBP' && _toCurrency == 'USD') {
        _result = (amount * widget.data.gbpToUsd) / 100;
      } else {
        _result = amount;
      }

      setState(() {
        _isConverting = false;
      });
    });
  }

  void _swapCurrencies() {
    setState(() {
      String temp = _fromCurrency;
      _fromCurrency = _toCurrency;
      _toCurrency = temp;
    });
    _convertCurrency();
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
    return number.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.compare_arrows_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'گۆڕەری دراو',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // From Currency
          _buildCurrencyInput(
            label: 'لە:',
            controller: _amountController,
            currency: _fromCurrency,
            onCurrencyChanged: (value) {
              setState(() {
                _fromCurrency = value!;
              });
              _convertCurrency();
            },
          ),

          const SizedBox(height: 16),

          // Swap Button
          Center(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
              ),
              child: IconButton(
                onPressed: _swapCurrencies,
                icon: const Icon(
                  Icons.swap_vert_rounded,
                  color: Colors.amber,
                  size: 28,
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // To Currency
          _buildCurrencyResult(
            label: 'بۆ:',
            result: _result,
            currency: _toCurrency,
            isConverting: _isConverting,
            onCurrencyChanged: (value) {
              setState(() {
                _toCurrency = value!;
              });
              _convertCurrency();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCurrencyInput({
    required String label,
    required TextEditingController controller,
    required String currency,
    required ValueChanged<String?> onCurrencyChanged,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: TextFormField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: InputDecoration(
                    hintText: '0.00',
                    hintStyle: TextStyle(
                      color: Colors.white.withOpacity(0.4),
                      fontSize: 18,
                    ),
                    border: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: currency,
                    isExpanded: true,
                    dropdownColor: const Color(0xFF1A1A2E),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    items: _currencies.entries.map((entry) {
                      return DropdownMenuItem<String>(
                        value: entry.key,
                        child: Text(
                          entry.value,
                          style: const TextStyle(fontSize: 12),
                        ),
                      );
                    }).toList(),
                    onChanged: onCurrencyChanged,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCurrencyResult({
    required String label,
    required double result,
    required String currency,
    required bool isConverting,
    required ValueChanged<String?> onCurrencyChanged,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.amber.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: isConverting
                    ? const SizedBox(
                        height: 24,
                        child: LinearProgressIndicator(
                          backgroundColor: Colors.white30,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      )
                    : Text(
                        _formatNumber(result),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: currency,
                    isExpanded: true,
                    dropdownColor: const Color(0xFF1A1A2E),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    items: _currencies.entries.map((entry) {
                      return DropdownMenuItem<String>(
                        value: entry.key,
                        child: Text(
                          entry.value,
                          style: const TextStyle(fontSize: 12),
                        ),
                      );
                    }).toList(),
                    onChanged: onCurrencyChanged,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
