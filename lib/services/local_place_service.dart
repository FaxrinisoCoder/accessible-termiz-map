import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/place_model.dart';

class LocalPlaceService {
  static const String _key = 'saved_places';

  Future<List<PlaceModel>> getPlaces() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? rawList = prefs.getStringList(_key);

    if (rawList == null || rawList.isEmpty) {
      return [];
    }

    return rawList.map((item) => PlaceModel.fromMap(jsonDecode(item))).toList();
  }

  Future<void> savePlace(PlaceModel place) async {
    final prefs = await SharedPreferences.getInstance();
    final current = await getPlaces();

    current.insert(0, place);

    final encoded = current.map((e) => jsonEncode(e.toMap())).toList();
    await prefs.setStringList(_key, encoded);
  }

  Future<void> replacePlace(PlaceModel updatedPlace) async {
    final prefs = await SharedPreferences.getInstance();
    final current = await getPlaces();

    final updated = current.map((place) {
      if (place.id == updatedPlace.id) {
        return updatedPlace;
      }
      return place;
    }).toList();

    final encoded = updated.map((e) => jsonEncode(e.toMap())).toList();
    await prefs.setStringList(_key, encoded);
  }

  // lib/services/local_place_service.dart

  Future<void> removePlace(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> stored = prefs.getStringList('saved_places') ?? [];

    final updated = stored
        .where((item) => PlaceModel.fromJson(jsonDecode(item)).id != id)
        .toList();

    await prefs.setStringList('saved_places', updated);
  }
}
