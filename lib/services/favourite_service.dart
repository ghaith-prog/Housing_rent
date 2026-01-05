import 'dart:convert';
import 'package:housing_loc/models/offre.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesService {
  static final FavoritesService _instance = FavoritesService._internal();
  factory FavoritesService() => _instance;
  FavoritesService._internal();

  static const String _favoritesKey = 'favorites';

  Future<void> toggleFavorite(Offre offre) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavoriteIds();
    
    if (favorites.contains(offre.id)) {
      favorites.remove(offre.id);
    } else {
      favorites.add(offre.id);
    }
    
    await prefs.setStringList(_favoritesKey, favorites.map((id) => id.toString()).toList());
  }

  Future<bool> isFavorite(Offre offre) async {
    final favorites = await getFavoriteIds();
    return favorites.contains(offre.id);
  }

  Future<List<String>> getFavoriteIds() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_favoritesKey) ?? [];
  }
}