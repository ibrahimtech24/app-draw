import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesManager {
  static const String _favoritesKey = 'currency_favorites';
  static List<String> _favorites = [];
  static bool _isInitialized = false;

  static Future<void> loadFavorites() async {
    if (_isInitialized) return;

    try {
      final prefs = await SharedPreferences.getInstance();
      final favoritesString = prefs.getString(_favoritesKey) ?? '[]';
      final favoritesList = jsonDecode(favoritesString) as List;
      _favorites = favoritesList.cast<String>();
      _isInitialized = true;
    } catch (e) {
      // If shared_preferences fails (e.g., on web), use in-memory storage
      if (kDebugMode) {
        print('FavoritesManager: Using in-memory storage. Error: $e');
      }
      _favorites = [];
      _isInitialized = true;
    }
  }

  static Future<void> saveFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_favoritesKey, jsonEncode(_favorites));
    } catch (e) {
      // Silently fail on web - favorites are kept in memory
      if (kDebugMode) {
        print('FavoritesManager: Could not save favorites. Error: $e');
      }
    }
  }

  static bool isFavorite(String currencyName) {
    return _favorites.contains(currencyName);
  }

  static Future<void> toggleFavorite(String currencyName) async {
    if (_favorites.contains(currencyName)) {
      _favorites.remove(currencyName);
    } else {
      _favorites.add(currencyName);
    }
    await saveFavorites();
  }

  static List<String> get favorites => List.unmodifiable(_favorites);

  static int get favoritesCount => _favorites.length;
}

class FavoriteButton extends StatefulWidget {
  final String currencyName;
  final VoidCallback? onToggle;

  const FavoriteButton({super.key, required this.currencyName, this.onToggle});

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isFavorite = FavoritesManager.isFavorite(widget.currencyName);

    return GestureDetector(
      onTap: () async {
        await FavoritesManager.toggleFavorite(widget.currencyName);
        _animationController.forward().then((_) {
          _animationController.reverse();
        });
        widget.onToggle?.call();
        setState(() {});
      },
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isFavorite
                    ? Colors.amber.withOpacity(0.2)
                    : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isFavorite
                      ? Colors.amber
                      : Colors.white.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Icon(
                isFavorite ? Icons.star : Icons.star_border,
                color: isFavorite ? Colors.amber : Colors.white70,
                size: 20,
              ),
            ),
          );
        },
      ),
    );
  }
}
