import 'package:shared_preferences/shared_preferences.dart';

class FavoriteService {
  static const String _favoritesKey = 'favorite_pokemon_numbers';

  Future<List<String>> getFavoritePokemonNumbers() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getStringList(_favoritesKey) ?? [];
  }

  Future<void> saveFavoritePokemonNumbers(List<String> favoriteNumbers) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setStringList(
      _favoritesKey,
      favoriteNumbers,
    );
  }
}