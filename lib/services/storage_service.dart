import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/deal.dart';

class StorageService {
  static const String _favoritesKey = 'favorites';

  /// Returns a list of all favorite [Deal]s with their [priority] level.
  Future<List<Deal>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> favoritesList = prefs.getStringList(_favoritesKey) ?? [];
    
    return favoritesList
        .map((item) => Deal.fromJson(json.decode(item)))
        .toList();
  }

  /// Adds a [deal] with a specific [priority] level to favorites.
  /// Priority levels: 1 (Red), 2 (Orange), 3 (Yellow).
  Future<void> addFavorite(Deal deal, int priority) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> favoritesList = prefs.getStringList(_favoritesKey) ?? [];
    
    // Create a new deal instance with the priority set
    final updatedDeal = deal.copyWith(priority: priority);
    final String dealJson = json.encode(updatedDeal.toJson());
    
    // Check if the deal is already in favorites and remove it (to update it)
    favoritesList.removeWhere((item) {
      final existingDeal = Deal.fromJson(json.decode(item));
      return existingDeal.dealID == deal.dealID;
    });
    
    // Add the new version
    favoritesList.add(dealJson);
    
    await prefs.setStringList(_favoritesKey, favoritesList);
  }

  /// Removes a favorite deal by its [dealID].
  Future<void> removeFavorite(String dealID) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> favoritesList = prefs.getStringList(_favoritesKey) ?? [];
    
    favoritesList.removeWhere((item) {
      final existingDeal = Deal.fromJson(json.decode(item));
      return existingDeal.dealID == dealID;
    });
    
    await prefs.setStringList(_favoritesKey, favoritesList);
  }
}
