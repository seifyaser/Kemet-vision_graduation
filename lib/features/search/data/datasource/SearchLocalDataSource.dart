import 'package:shared_preferences/shared_preferences.dart';

abstract class SearchHistoryLocalDataSource {
  Future<List<String>> getHistory();
  Future<void> saveQuery(String query);
  Future<void> clearHistory();
}

class SearchHistoryLocalDataSourceImpl
    implements SearchHistoryLocalDataSource {
  static const _key = 'search_history';
  static const _maxItems = 5;

  @override
  Future<List<String>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_key) ?? [];
  }

  @override
  Future<void> saveQuery(String query) async {
    final prefs = await SharedPreferences.getInstance();
    final history = prefs.getStringList(_key) ?? [];

    final value = query.trim();
    if (value.isEmpty) return;

    history.remove(value);
    history.insert(0, value);

    if (history.length > _maxItems) {
      history.removeLast();
    }

    await prefs.setStringList(_key, history);
  }

  @override
  Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
