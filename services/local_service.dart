import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/amiibo_model.dart';

class LocalService {
  static const String keyFavorite = 'favoriteAmiibo';

  Future<List<Amiibo>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(keyFavorite) ?? [];
    return list.map((e) => Amiibo.fromJson(jsonDecode(e))).toList();
  }

  Future<void> saveFavorites(List<Amiibo> favorites) async {
    final prefs = await SharedPreferences.getInstance();
    final list = favorites.map((e) => jsonEncode(e.toJson())).toList();
    await prefs.setStringList(keyFavorite, list);
  }

  Future<void> toggleFavorite(Amiibo amiibo) async {
    final list = await getFavorites();
    final exists = list.any((a) => a.head == amiibo.head && a.tail == amiibo.tail);
    if (exists) {
      final newList = list.where((a) => !(a.head == amiibo.head && a.tail == amiibo.tail)).toList();
      await saveFavorites(newList);
    } else {
      list.add(amiibo);
      await saveFavorites(list);
    }
  }

  Future<bool> isFavorite(Amiibo amiibo) async {
    final list = await getFavorites();
    return list.any((a) => a.head == amiibo.head && a.tail == amiibo.tail);
  }
}
