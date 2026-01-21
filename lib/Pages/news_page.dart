import 'package:flutter/material.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  bool _isLoading = false;
  String _selectedCategory = 'all';

  final List<Map<String, dynamic>> _news = [
    {
      'title': 'نرخی دۆلار بەرزبووەتەوە لە بازاڕی هەولێر',
      'summary':
          'نرخی دۆلار لە بازاڕی هەولێر بەرزبووەتەوە و گەیشتووەتە ١٤٧٠ دینار بۆ هەر دۆلارێک.',
      'source': 'ڕووداو',
      'time': '٢ کاتژمێر لەمەوپێش',
      'icon': '📈',
      'category': 'currency',
    },
    {
      'title': 'بانکی ناوەندی عێراق پلانی نوێ بۆ جێگیرکردنی نرخ',
      'summary':
          'بانکی ناوەندی عێراق پلانی نوێی هەیە بۆ جێگیرکردنی نرخی دینار لە بەرامبەر دۆلار.',
      'source': 'NRT',
      'time': '٥ کاتژمێر لەمەوپێش',
      'icon': '🏦',
      'category': 'economy',
    },
    {
      'title': 'نرخی زێڕ لە بازاڕەکانی جیهان بەرزبووەتەوە',
      'summary':
          'نرخی زێڕ لە بازاڕەکانی جیهان بەرزبووەتەوە و گەیشتووەتە ٢٣٠٠ دۆلار بۆ هەر ئۆنسێک.',
      'source': 'Reuters',
      'time': '١ ڕۆژ لەمەوپێش',
      'icon': '🥇',
      'category': 'gold',
    },
    {
      'title': 'یۆرۆ کەمبووەتەوە لە بەرامبەر دۆلار',
      'summary':
          'یۆرۆ کەمبووەتەوە بەهۆی بڕیارەکانی بانکی ناوەندی ئەوروپا سەبارەت بە رێژەی سوود.',
      'source': 'BBC',
      'time': '٢ ڕۆژ لەمەوپێش',
      'icon': '🇪🇺',
      'category': 'currency',
    },
    {
      'title': 'نرخی نەوت بەرزبووەتەوە',
      'summary':
          'نرخی نەوتی خاو بەرزبووەتەوە و گەیشتووەتە ٨٥ دۆلار بۆ هەر بەرمیلێک.',
      'source': 'Bloomberg',
      'time': '٣ ڕۆژ لەمەوپێش',
      'icon': '🛢️',
      'category': 'oil',
    },
  ];

  final List<Map<String, String>> _categories = [
    {'id': 'all', 'name': 'هەموو', 'icon': '📰'},
    {'id': 'currency', 'name': 'دراو', 'icon': '💵'},
    {'id': 'gold', 'name': 'زێڕ', 'icon': '🥇'},
    {'id': 'oil', 'name': 'نەوت', 'icon': '🛢️'},
    {'id': 'economy', 'name': 'ئابووری', 'icon': '🏦'},
  ];

  List<Map<String, dynamic>> get _filteredNews {
    if (_selectedCategory == 'all') return _news;
    return _news.where((n) => n['category'] == _selectedCategory).toList();
  }

  Future<void> _refreshNews() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1));
    setState(() => _isLoading = false);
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
              _buildCategoryFilter(),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: _refreshNews,
                  color: Colors.amber,
                  child: _isLoading
                      ? const Center(
                          child: CircularProgressIndicator(color: Colors.amber),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: _filteredNews.length,
                          itemBuilder: (context, index) =>
                              _buildNewsCard(_filteredNews[index]),
                        ),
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
                colors: [Colors.blue, Colors.cyan],
              ),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Center(
              child: Text('📰', style: TextStyle(fontSize: 28)),
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'هەواڵەکان',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'هەواڵی ئابووری و دراو',
                  style: TextStyle(color: Colors.white54, fontSize: 12),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: _refreshNews,
            icon: const Text('🔄', style: TextStyle(fontSize: 24)),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilter() {
    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = category['id'] == _selectedCategory;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = category['id']!),
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: isSelected
                    ? Colors.amber
                    : Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Row(
                children: [
                  Text(category['icon']!, style: const TextStyle(fontSize: 16)),
                  const SizedBox(width: 6),
                  Text(
                    category['name']!,
                    style: TextStyle(
                      color: isSelected ? Colors.black : Colors.white,
                      fontWeight: FontWeight.w600,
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

  Widget _buildNewsCard(Map<String, dynamic> news) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: InkWell(
        onTap: () => _showNewsDetail(news),
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(news['icon'], style: const TextStyle(fontSize: 32)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          news['title'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          news['summary'],
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.6),
                            fontSize: 13,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.amber.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      news['source'],
                      style: const TextStyle(
                        color: Colors.amber,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '🕐 ${news['time']}',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.5),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showNewsDetail(Map<String, dynamic> news) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1a1a2e), Color(0xFF16213e)],
          ),
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(news['icon'], style: const TextStyle(fontSize: 60)),
                    const SizedBox(height: 16),
                    Text(
                      news['title'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.amber.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            news['source'],
                            style: const TextStyle(
                              color: Colors.amber,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          '🕐 ${news['time']}',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.5),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Text(
                      news['summary'],
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 16,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'ئەم هەواڵە تەنها بۆ نموونەیە. لە داهاتوودا هەواڵی ڕاستەقینە لێرە نیشان دەدرێت.',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
