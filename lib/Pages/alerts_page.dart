import 'package:flutter/material.dart';

class AlertsPage extends StatefulWidget {
  const AlertsPage({super.key});

  @override
  State<AlertsPage> createState() => _AlertsPageState();
}

class _AlertsPageState extends State<AlertsPage> {
  final List<Map<String, dynamic>> _alerts = [
    {
      'currency': 'USD',
      'icon': '🇺🇸',
      'targetPrice': 1500,
      'type': 'above',
      'enabled': true,
    },
    {
      'currency': 'EUR',
      'icon': '🇪🇺',
      'targetPrice': 1550,
      'type': 'below',
      'enabled': true,
    },
    {
      'currency': 'GBP',
      'icon': '🇬🇧',
      'targetPrice': 1900,
      'type': 'above',
      'enabled': false,
    },
  ];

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
                child: _alerts.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: _alerts.length,
                        itemBuilder: (context, index) =>
                            _buildAlertCard(_alerts[index], index),
                      ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddAlertDialog(),
        backgroundColor: Colors.amber,
        icon: const Text('➕', style: TextStyle(fontSize: 20)),
        label: const Text(
          'ئاگاداری نوێ',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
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
                colors: [Colors.orange, Colors.red],
              ),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Center(
              child: Text('🔔', style: TextStyle(fontSize: 28)),
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ئاگاداریەکان',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'ئاگادار دەبیتەوە کاتێک نرخ گەیشت',
                  style: TextStyle(color: Colors.white54, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('🔕', style: TextStyle(fontSize: 80)),
          const SizedBox(height: 16),
          const Text(
            'هیچ ئاگاداریەک نییە',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'ئاگاداری نوێ زیاد بکە بۆ شوێنپێگرتنی نرخ',
            style: TextStyle(color: Colors.white.withOpacity(0.6)),
          ),
        ],
      ),
    );
  }

  Widget _buildAlertCard(Map<String, dynamic> alert, int index) {
    final isAbove = alert['type'] == 'above';
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: alert['enabled']
              ? Colors.amber.withOpacity(0.3)
              : Colors.white.withOpacity(0.1),
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(alert['icon'], style: const TextStyle(fontSize: 28)),
          ),
        ),
        title: Row(
          children: [
            Text(
              alert['currency'],
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: isAbove
                    ? Colors.green.withOpacity(0.2)
                    : Colors.red.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                isAbove ? '⬆️ بەرزتر' : '⬇️ نزمتر',
                style: TextStyle(
                  color: isAbove ? Colors.green : Colors.red,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            '${alert['targetPrice']} IQD',
            style: const TextStyle(
              color: Colors.amber,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Switch(
              value: alert['enabled'],
              onChanged: (value) {
                setState(() {
                  _alerts[index]['enabled'] = value;
                });
              },
              activeThumbColor: Colors.amber,
            ),
            IconButton(
              onPressed: () {
                setState(() {
                  _alerts.removeAt(index);
                });
              },
              icon: const Text('🗑️', style: TextStyle(fontSize: 20)),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddAlertDialog() {
    String selectedCurrency = 'USD';
    String alertType = 'above';
    final priceController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: const Color(0xFF1a1a2e),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Row(
            children: [
              Text('🔔', style: TextStyle(fontSize: 28)),
              SizedBox(width: 12),
              Text('ئاگاداری نوێ', style: TextStyle(color: Colors.white)),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Currency selector
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: DropdownButton<String>(
                  value: selectedCurrency,
                  isExpanded: true,
                  dropdownColor: const Color(0xFF1a1a2e),
                  underline: const SizedBox(),
                  style: const TextStyle(color: Colors.white),
                  items: ['USD', 'EUR', 'GBP', 'TRY', 'AED']
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (value) =>
                      setDialogState(() => selectedCurrency = value!),
                ),
              ),
              const SizedBox(height: 16),
              // Alert type
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setDialogState(() => alertType = 'above'),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: alertType == 'above'
                              ? Colors.green.withOpacity(0.2)
                              : Colors.white.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: alertType == 'above'
                                ? Colors.green
                                : Colors.white.withOpacity(0.1),
                          ),
                        ),
                        child: Column(
                          children: [
                            const Text('⬆️', style: TextStyle(fontSize: 24)),
                            const SizedBox(height: 4),
                            Text(
                              'بەرزتر لە',
                              style: TextStyle(
                                color: alertType == 'above'
                                    ? Colors.green
                                    : Colors.white54,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setDialogState(() => alertType = 'below'),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: alertType == 'below'
                              ? Colors.red.withOpacity(0.2)
                              : Colors.white.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: alertType == 'below'
                                ? Colors.red
                                : Colors.white.withOpacity(0.1),
                          ),
                        ),
                        child: Column(
                          children: [
                            const Text('⬇️', style: TextStyle(fontSize: 24)),
                            const SizedBox(height: 4),
                            Text(
                              'نزمتر لە',
                              style: TextStyle(
                                color: alertType == 'below'
                                    ? Colors.red
                                    : Colors.white54,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Price input
              TextField(
                controller: priceController,
                keyboardType: TextInputType.number,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'نرخی ئامانج (IQD)',
                  labelStyle: const TextStyle(color: Colors.white54),
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.1),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'پاشگەزبوونەوە',
                style: TextStyle(color: Colors.white54),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (priceController.text.isNotEmpty) {
                  setState(() {
                    _alerts.add({
                      'currency': selectedCurrency,
                      'icon': _getCurrencyIcon(selectedCurrency),
                      'targetPrice': int.parse(priceController.text),
                      'type': alertType,
                      'enabled': true,
                    });
                  });
                  Navigator.pop(context);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'زیادکردن',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getCurrencyIcon(String code) {
    switch (code) {
      case 'USD':
        return '🇺🇸';
      case 'EUR':
        return '🇪🇺';
      case 'GBP':
        return '🇬🇧';
      case 'TRY':
        return '🇹🇷';
      case 'AED':
        return '🇦🇪';
      default:
        return '💵';
    }
  }
}
