import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notificationsEnabled = true;
  bool _darkMode = true;
  bool _autoRefresh = true;
  String _selectedLanguage = 'کوردی';
  int _refreshInterval = 60;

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
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    _buildSection('🔔 ئاگاداریەکان', [
                      _buildSwitchTile(
                        'ئاگادارکردنەوەکان',
                        'وەرگرتنی ئاگادارکردنەوە کاتێک نرخ گۆڕا',
                        '🔔',
                        _notificationsEnabled,
                        (value) =>
                            setState(() => _notificationsEnabled = value),
                      ),
                    ]),
                    const SizedBox(height: 16),
                    _buildSection('🎨 ڕووکار', [
                      _buildSwitchTile(
                        'دۆخی تاریک',
                        'بەکارهێنانی ڕەنگی تاریک',
                        '🌙',
                        _darkMode,
                        (value) => setState(() => _darkMode = value),
                      ),
                    ]),
                    const SizedBox(height: 16),
                    _buildSection('🔄 نوێکردنەوە', [
                      _buildSwitchTile(
                        'نوێکردنەوەی ئۆتۆماتیکی',
                        'نوێکردنەوەی نرخەکان بە شێوەی ئۆتۆماتیکی',
                        '🔄',
                        _autoRefresh,
                        (value) => setState(() => _autoRefresh = value),
                      ),
                      _buildIntervalSelector(),
                    ]),
                    const SizedBox(height: 16),
                    _buildSection('🌐 زمان', [_buildLanguageSelector()]),
                    const SizedBox(height: 16),
                    _buildSection('📱 ئەپ', [
                      _buildActionTile(
                        'سڕینەوەی کاش',
                        'سڕینەوەی داتای پاشەکەوتکراو',
                        '🗑️',
                        () {
                          _showConfirmDialog(
                            'سڕینەوەی کاش',
                            'دڵنیایت لە سڕینەوەی کاش؟',
                          );
                        },
                      ),
                      _buildActionTile(
                        'هاوکاری',
                        'پەیوەندی بە تیمی پشتگیری',
                        '💬',
                        () {},
                      ),
                      _buildActionTile(
                        'هەڵسەنگاندن',
                        'هەڵسەنگاندنی ئەپ لە فرۆشگا',
                        '⭐',
                        () {},
                      ),
                    ]),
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
                colors: [Colors.purple, Colors.blue],
              ),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Center(
              child: Text('⚙️', style: TextStyle(fontSize: 28)),
            ),
          ),
          const SizedBox(width: 12),
          const Text(
            'ڕێکخستنەکان',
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

  Widget _buildSection(String title, List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.amber,
              ),
            ),
          ),
          ...children,
        ],
      ),
    );
  }

  Widget _buildSwitchTile(
    String title,
    String subtitle,
    String icon,
    bool value,
    Function(bool) onChanged,
  ) {
    return ListTile(
      leading: Text(icon, style: const TextStyle(fontSize: 24)),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 12),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeThumbColor: Colors.amber,
      ),
    );
  }

  Widget _buildIntervalSelector() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          const Text('⏱️', style: TextStyle(fontSize: 24)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'کاتی نوێکردنەوە',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'هەر $_refreshInterval چرکە',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.amber.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: DropdownButton<int>(
              value: _refreshInterval,
              dropdownColor: const Color(0xFF1a1a2e),
              underline: const SizedBox(),
              style: const TextStyle(color: Colors.amber),
              items: [30, 60, 120, 300]
                  .map(
                    (e) => DropdownMenuItem(value: e, child: Text('$e چرکە')),
                  )
                  .toList(),
              onChanged: (value) => setState(() => _refreshInterval = value!),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageSelector() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const Text('🌐', style: TextStyle(fontSize: 24)),
          const SizedBox(width: 16),
          const Expanded(
            child: Text(
              'زمان',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.amber.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: DropdownButton<String>(
              value: _selectedLanguage,
              dropdownColor: const Color(0xFF1a1a2e),
              underline: const SizedBox(),
              style: const TextStyle(color: Colors.amber),
              items: [
                'کوردی',
                'عربی',
                'English',
              ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (value) => setState(() => _selectedLanguage = value!),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionTile(
    String title,
    String subtitle,
    String icon,
    VoidCallback onTap,
  ) {
    return ListTile(
      onTap: onTap,
      leading: Text(icon, style: const TextStyle(fontSize: 24)),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 12),
      ),
      trailing: const Text('▶️', style: TextStyle(fontSize: 16)),
    );
  }

  void _showConfirmDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1a1a2e),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        content: Text(message, style: const TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('نەخێر', style: TextStyle(color: Colors.white54)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('کاش سڕایەوە'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
            child: const Text('بەڵێ', style: TextStyle(color: Colors.black)),
          ),
        ],
      ),
    );
  }
}
