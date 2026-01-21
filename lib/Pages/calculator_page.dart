import 'package:flutter/material.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String _display = '0';
  String _expression = '';
  double _firstNumber = 0;
  String _operation = '';
  bool _shouldResetDisplay = false;

  final List<Map<String, dynamic>> _buttons = [
    {'text': 'C', 'color': Colors.red, 'type': 'clear'},
    {'text': '±', 'color': Colors.orange, 'type': 'sign'},
    {'text': '%', 'color': Colors.orange, 'type': 'percent'},
    {'text': '÷', 'color': Colors.amber, 'type': 'operator'},
    {'text': '7', 'color': Colors.white, 'type': 'number'},
    {'text': '8', 'color': Colors.white, 'type': 'number'},
    {'text': '9', 'color': Colors.white, 'type': 'number'},
    {'text': '×', 'color': Colors.amber, 'type': 'operator'},
    {'text': '4', 'color': Colors.white, 'type': 'number'},
    {'text': '5', 'color': Colors.white, 'type': 'number'},
    {'text': '6', 'color': Colors.white, 'type': 'number'},
    {'text': '-', 'color': Colors.amber, 'type': 'operator'},
    {'text': '1', 'color': Colors.white, 'type': 'number'},
    {'text': '2', 'color': Colors.white, 'type': 'number'},
    {'text': '3', 'color': Colors.white, 'type': 'number'},
    {'text': '+', 'color': Colors.amber, 'type': 'operator'},
    {'text': '⌫', 'color': Colors.orange, 'type': 'backspace'},
    {'text': '0', 'color': Colors.white, 'type': 'number'},
    {'text': '.', 'color': Colors.white, 'type': 'decimal'},
    {'text': '=', 'color': Colors.green, 'type': 'equals'},
  ];

  void _onButtonPressed(Map<String, dynamic> button) {
    setState(() {
      switch (button['type']) {
        case 'number':
          _handleNumber(button['text']);
          break;
        case 'operator':
          _handleOperator(button['text']);
          break;
        case 'equals':
          _handleEquals();
          break;
        case 'clear':
          _handleClear();
          break;
        case 'decimal':
          _handleDecimal();
          break;
        case 'sign':
          _handleSign();
          break;
        case 'percent':
          _handlePercent();
          break;
        case 'backspace':
          _handleBackspace();
          break;
      }
    });
  }

  void _handleNumber(String number) {
    if (_shouldResetDisplay) {
      _display = number;
      _shouldResetDisplay = false;
    } else {
      _display = _display == '0' ? number : _display + number;
    }
  }

  void _handleOperator(String op) {
    _firstNumber = double.parse(_display);
    _operation = op;
    _expression = '$_display $op';
    _shouldResetDisplay = true;
  }

  void _handleEquals() {
    if (_operation.isEmpty) return;

    double secondNumber = double.parse(_display);
    double result = 0;

    switch (_operation) {
      case '+':
        result = _firstNumber + secondNumber;
        break;
      case '-':
        result = _firstNumber - secondNumber;
        break;
      case '×':
        result = _firstNumber * secondNumber;
        break;
      case '÷':
        result = secondNumber != 0 ? _firstNumber / secondNumber : 0;
        break;
    }

    _expression = '$_expression $_display =';
    _display = _formatResult(result);
    _operation = '';
    _shouldResetDisplay = true;
  }

  void _handleClear() {
    _display = '0';
    _expression = '';
    _firstNumber = 0;
    _operation = '';
    _shouldResetDisplay = false;
  }

  void _handleDecimal() {
    if (!_display.contains('.')) {
      _display += '.';
    }
  }

  void _handleSign() {
    if (_display != '0') {
      if (_display.startsWith('-')) {
        _display = _display.substring(1);
      } else {
        _display = '-$_display';
      }
    }
  }

  void _handlePercent() {
    double value = double.parse(_display);
    _display = _formatResult(value / 100);
  }

  void _handleBackspace() {
    if (_display.length > 1) {
      _display = _display.substring(0, _display.length - 1);
    } else {
      _display = '0';
    }
  }

  String _formatResult(double result) {
    if (result == result.toInt()) {
      return result.toInt().toString();
    }
    return result
        .toStringAsFixed(6)
        .replaceAll(RegExp(r'0+$'), '')
        .replaceAll(RegExp(r'\.$'), '');
  }

  @override
  Widget build(BuildContext context) {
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
                child: Column(
                  children: [
                    Expanded(child: _buildDisplay()),
                    _buildQuickConvert(),
                    _buildKeypad(),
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
                colors: [Colors.teal, Colors.cyan],
              ),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Center(
              child: Text('🧮', style: TextStyle(fontSize: 28)),
            ),
          ),
          const SizedBox(width: 12),
          const Text(
            'ژمێرەر',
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

  Widget _buildDisplay() {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (_expression.isNotEmpty)
            Text(
              _expression,
              style: TextStyle(
                color: Colors.white.withOpacity(0.5),
                fontSize: 20,
              ),
            ),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              _display,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 64,
                fontWeight: FontWeight.w300,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickConvert() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildConvertItem(
            '💵',
            'USD',
            _formatCurrency(double.tryParse(_display) ?? 0, 1470),
          ),
          Container(width: 1, height: 30, color: Colors.white.withOpacity(0.1)),
          _buildConvertItem(
            '🇪🇺',
            'EUR',
            _formatCurrency(double.tryParse(_display) ?? 0, 1610),
          ),
          Container(width: 1, height: 30, color: Colors.white.withOpacity(0.1)),
          _buildConvertItem(
            '🇬🇧',
            'GBP',
            _formatCurrency(double.tryParse(_display) ?? 0, 1880),
          ),
        ],
      ),
    );
  }

  Widget _buildConvertItem(String icon, String code, String value) {
    return Column(
      children: [
        Text(icon, style: const TextStyle(fontSize: 20)),
        const SizedBox(height: 4),
        Text(
          code,
          style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 11),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.amber,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  String _formatCurrency(double amount, double rate) {
    final result = amount * rate;
    if (result >= 1000000) {
      return '${(result / 1000000).toStringAsFixed(1)}M';
    } else if (result >= 1000) {
      return '${(result / 1000).toStringAsFixed(1)}K';
    }
    return result.toStringAsFixed(0);
  }

  Widget _buildKeypad() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.3,
        ),
        itemCount: _buttons.length,
        itemBuilder: (context, index) {
          final button = _buttons[index];
          return _buildButton(button);
        },
      ),
    );
  }

  Widget _buildButton(Map<String, dynamic> button) {
    final isOperator =
        button['type'] == 'operator' || button['type'] == 'equals';
    final isNumber = button['type'] == 'number';

    return GestureDetector(
      onTap: () => _onButtonPressed(button),
      child: Container(
        decoration: BoxDecoration(
          gradient: isOperator
              ? LinearGradient(
                  colors: button['text'] == '='
                      ? [Colors.green, Colors.green.shade700]
                      : [Colors.amber, Colors.orange],
                )
              : null,
          color: isOperator
              ? null
              : Colors.white.withOpacity(isNumber ? 0.1 : 0.05),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isOperator
                ? Colors.transparent
                : Colors.white.withOpacity(0.1),
          ),
        ),
        child: Center(
          child: Text(
            button['text'],
            style: TextStyle(
              color: isOperator ? Colors.white : button['color'],
              fontSize: 28,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
