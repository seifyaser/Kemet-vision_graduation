import 'dart:convert';

import 'package:hive/hive.dart';
import 'package:kemetvision/features/DiscoverPage/data/models/categoryPlaceModel.dart';

abstract class DiscoverLocalDataSource {
  Future<List<CategoryPlaceModel>> getCachedPlaces(String category);
  Future<void> cachePlaces(String category, List<CategoryPlaceModel> places);
}

class DiscoverLocalDataSourceImpl implements DiscoverLocalDataSource {
  static const String _boxName = 'discover_places';

  Future<Box> _openBox() async {
    return await Hive.openBox(_boxName);
  }

  @override
  Future<List<CategoryPlaceModel>> getCachedPlaces(String category) async {
    final box = await _openBox();
    final cached = box.get(category);

    if (cached == null) return [];

    final List decoded = jsonDecode(cached);
    return decoded.map((item) => CategoryPlaceModel.fromJson(item)).toList();
  }

  @override
  Future<void> cachePlaces(
      String category, List<CategoryPlaceModel> places) async {
    final box = await _openBox();
    final encoded = jsonEncode(places.map((p) => p.toJson()).toList());
    await box.put(category, encoded);
  }
}
