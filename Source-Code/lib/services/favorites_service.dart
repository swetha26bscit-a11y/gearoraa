import 'package:flutter/foundation.dart';

class FavoritesService {
  FavoritesService._();

  /// Set of favorite equipment IDs.
  static final ValueNotifier<Set<int>> favorites = ValueNotifier<Set<int>>(<int>{});

  static bool isFavorite(int id) => favorites.value.contains(id);

  static void toggle(int id) {
    final next = Set<int>.from(favorites.value);
    if (next.contains(id)) {
      next.remove(id);
    } else {
      next.add(id);
    }
    favorites.value = next;
  }
}
