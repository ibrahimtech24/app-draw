import 'package:api_course/Pages/about_page.dart';
import 'package:api_course/Pages/alerts_page.dart';
import 'package:api_course/Pages/calculator_page.dart';
import 'package:api_course/Pages/charts_page.dart';
import 'package:api_course/Pages/chat_page.dart';
import 'package:api_course/Pages/favorites_page.dart';
import 'package:api_course/Pages/news_page.dart';
import 'package:api_course/Pages/settings_page.dart';
import 'package:api_course/Pages/smart_trader_page.dart';
import 'package:api_course/Pages/weather_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'نرخی دراو',
      theme: ThemeData(useMaterial3: true, fontFamily: 'Roboto'),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<Widget> _pages = [
    const CurrencyHomePage(),
    const WeatherPage(),
    const ChatPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: _buildDrawer(),
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF1a1a2e), Color(0xFF16213e)],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex > 2 ? 3 : _currentIndex,
          onTap: (index) {
            if (index == 3) {
              _scaffoldKey.currentState?.openDrawer();
            } else {
              setState(() => _currentIndex = index);
            }
          },
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedItemColor: Colors.amber,
          unselectedItemColor: Colors.white54,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Text('💰', style: TextStyle(fontSize: 24)),
              activeIcon: Text('💰', style: TextStyle(fontSize: 28)),
              label: 'دراو',
            ),
            BottomNavigationBarItem(
              icon: Text('🌤️', style: TextStyle(fontSize: 24)),
              activeIcon: Text('🌤️', style: TextStyle(fontSize: 28)),
              label: 'کەش و هەوا',
            ),
            BottomNavigationBarItem(
              icon: Text('🤖', style: TextStyle(fontSize: 24)),
              activeIcon: Text('🤖', style: TextStyle(fontSize: 28)),
              label: 'چات',
            ),
            BottomNavigationBarItem(
              icon: Text('☰', style: TextStyle(fontSize: 24)),
              activeIcon: Text('☰', style: TextStyle(fontSize: 28)),
              label: 'زیاتر',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: const Color(0xFF1a1a2e),
      child: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.amber.withOpacity(0.2),
                    Colors.orange.withOpacity(0.1),
                  ],
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
                      ),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Center(
                      child: Text('💰', style: TextStyle(fontSize: 32)),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'نرخی دراو',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'نرخی نزیکەی دراو',
                          style: TextStyle(color: Colors.white54, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Menu Items
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: [
                  _buildDrawerItem('📈', 'نموودارەکان', () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ChartsPage()),
                    );
                  }),
                  _buildDrawerItem('🔔', 'ئاگاداریەکان', () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AlertsPage()),
                    );
                  }),
                  _buildDrawerItem('⭐', 'دڵخوازەکان', () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const FavoritesPage()),
                    );
                  }),
                  _buildDrawerItem('📰', 'هەواڵەکان', () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const NewsPage()),
                    );
                  }),
                  _buildDrawerItem('🧮', 'ژمێرەر', () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CalculatorPage()),
                    );
                  }),
                  const Divider(color: Colors.white12, height: 32),
                  _buildDrawerItem('⚙️', 'ڕێکخستنەکان', () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const SettingsPage()),
                    );
                  }),
                  _buildDrawerItem('ℹ️', 'دەربارەی ئەپ', () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AboutPage()),
                    );
                  }),
                ],
              ),
            ),
            // Footer
            Container(
              padding: const EdgeInsets.all(16),
              child: Text(
                'وەشان 1.0.0',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.4),
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(String icon, String title, VoidCallback onTap) {
    return ListTile(
      onTap: onTap,
      leading: Text(icon, style: const TextStyle(fontSize: 24)),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: const Text(
        '▶',
        style: TextStyle(color: Colors.white30, fontSize: 12),
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      hoverColor: Colors.white.withOpacity(0.05),
    );
  }
}
