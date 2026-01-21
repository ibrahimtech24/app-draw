import 'package:flutter/material.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  final List<Map<String, dynamic>> _favorites = [
    {
      'code': 'USD',
      'name': 'دۆلاری ئەمریکی',
      'icon': '🇺🇸',
      'price': 1470,
      'change': 0.82,
    },
    {
      'code': 'EUR',
      'name': 'یۆرۆ',
      'icon': '🇪🇺',
      'price': 1610,
      'change': 0.63,
    },
    {
      'code': 'GBP',
      'name': 'پاوندی بەریتانی',
      'icon': '🇬🇧',
      'price': 1880,
      'change': -0.21,
    },
  ];

  final List<Map<String, dynamic>> _availableCurrencies = [
    {'code': 'TRY', 'name': 'لیرەی تورکی', 'icon': '🇹🇷'},
    {'code': 'AED', 'name': 'دیرهەمی ئیماراتی', 'icon': '🇦🇪'},
    {'code': 'SAR', 'name': 'ڕیاڵی سعودی', 'icon': '🇸🇦'},
    {'code': 'KWD', 'name': 'دیناری کویتی', 'icon': '🇰🇼'},
    {'code': 'CAD', 'name': 'دۆلاری کەنەدی', 'icon': '🇨🇦'},
    {'code': 'AUD', 'name': 'دۆلاری ئوسترالی', 'icon': '🇦🇺'},
    {'code': 'JPY', 'name': 'یەنی ژاپۆنی', 'icon': '🇯🇵'},
    {'code': 'CHF', 'name': 'فرانکی سویسری', 'icon': '🇨🇭'},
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
                child: _favorites.isEmpty
                    ? _buildEmptyState()
                    : ReorderableListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: _favorites.length,
                        onReorder: (oldIndex, newIndex) {
                          setState(() {
                            if (newIndex > oldIndex) newIndex--;
                            final item = _favorites.removeAt(oldIndex);
                            _favorites.insert(newIndex, item);
                          });
                        },
                        itemBuilder: (context, index) =>
                            _buildFavoriteCard(_favorites[index], index),
                      ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddFavoriteDialog(),
        backgroundColor: Colors.amber,
        icon: const Text('➕', style: TextStyle(fontSize: 20)),
        label: const Text(
          'زیادکردن',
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
                colors: [Colors.pink, Colors.purple],
              ),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Center(
              child: Text('⭐', style: TextStyle(fontSize: 28)),
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'دڵخوازەکان',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'دراوە دڵخوازەکانت',
                  style: TextStyle(color: Colors.white54, fontSize: 12),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.amber.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '${_favorites.length}',
              style: const TextStyle(
                color: Colors.amber,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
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
          const Text('⭐', style: TextStyle(fontSize: 80)),
          const SizedBox(height: 16),
          const Text(
            'هیچ دڵخوازێک نییە',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'دراوە دڵخوازەکانت زیاد بکە',
            style: TextStyle(color: Colors.white.withOpacity(0.6)),
          ),
        ],
      ),
    );
  }

  Widget _buildFavoriteCard(Map<String, dynamic> favorite, int index) {
    final isPositive = favorite['change'] >= 0;
    return Container(
      key: ValueKey(favorite['code']),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.08),
            Colors.white.withOpacity(0.03),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Center(
            child: Text(favorite['icon'], style: const TextStyle(fontSize: 32)),
          ),
        ),
        title: Row(
          children: [
            Text(
              favorite['code'],
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              favorite['name'],
              style: TextStyle(
                color: Colors.white.withOpacity(0.5),
                fontSize: 12,
              ),
            ),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Row(
            children: [
              Text(
                '${favorite['price']} IQD',
                style: const TextStyle(
                  color: Colors.amber,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isPositive
                      ? Colors.green.withOpacity(0.2)
                      : Colors.red.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${isPositive ? '+' : ''}${favorite['change']}%',
                  style: TextStyle(
                    color: isPositive ? Colors.green : Colors.red,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              '≡',
              style: TextStyle(color: Colors.white54, fontSize: 24),
            ),
            const SizedBox(width: 8),
            IconButton(
              onPressed: () {
                setState(() {
                  _favorites.removeAt(index);
                });
              },
              icon: const Text('🗑️', style: TextStyle(fontSize: 20)),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddFavoriteDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1a1a2e),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Text('⭐', style: TextStyle(fontSize: 28)),
            SizedBox(width: 12),
            Text('زیادکردنی دڵخواز', style: TextStyle(color: Colors.white)),
          ],
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: _availableCurrencies.length,
            itemBuilder: (context, index) {
              final currency = _availableCurrencies[index];
              final isAlreadyFavorite = _favorites.any(
                (f) => f['code'] == currency['code'],
              );
              return ListTile(
                enabled: !isAlreadyFavorite,
                leading: Text(
                  currency['icon'],
                  style: const TextStyle(fontSize: 28),
                ),
                title: Text(
                  currency['code'],
                  style: TextStyle(
                    color: isAlreadyFavorite ? Colors.white38 : Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  currency['name'],
                  style: TextStyle(
                    color: isAlreadyFavorite ? Colors.white24 : Colors.white54,
                  ),
                ),
                trailing: isAlreadyFavorite
                    ? const Text('✅', style: TextStyle(fontSize: 18))
                    : const Text('➕', style: TextStyle(fontSize: 18)),
                onTap: isAlreadyFavorite
                    ? null
                    : () {
                        setState(() {
                          _favorites.add({
                            ...currency,
                            'price': 1000 + (index * 100),
                            'change': (index % 2 == 0) ? 0.5 : -0.3,
                          });
                        });
                        Navigator.pop(context);
                      },
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'داخستن',
              style: TextStyle(color: Colors.white54),
            ),
          ),
        ],
      ),
    );
  }
}
