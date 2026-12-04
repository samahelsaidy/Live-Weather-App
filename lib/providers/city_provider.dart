import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/city.dart';

/// Holds the currently selected city.
class CityNotifier extends Notifier<City> {
  @override
  City build() => cities.first; // Cairo is the initial city

  void selectCity(City city) {
    state = city; // changing state tells every watcher to rebuild
  }
}

final selectedCityProvider =
    NotifierProvider<CityNotifier, City>(CityNotifier.new);
