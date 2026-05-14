import 'package:flutter/material.dart';

import '../models/map_location_model.dart';

abstract class MapRemoteDataSource {
  Future<List<MapLocationModel>> getLocations();
}

/// Returns static seed data matching the HTML design.
/// Swap for a real API call when a backend endpoint exists.
class MapRemoteDataSourceImpl implements MapRemoteDataSource {
  const MapRemoteDataSourceImpl();

  @override
  Future<List<MapLocationModel>> getLocations() async {
    return const [
      MapLocationModel(
        id: '1',
        name: 'North America',
        fx: 0.18,
        fy: 0.40,
        icon: Icons.location_on,
      ),
      MapLocationModel(
        id: '2',
        name: 'East Asia',
        fx: 0.75,
        fy: 0.41,
        icon: Icons.business,
      ),
      MapLocationModel(
        id: '3',
        name: 'South Africa',
        fx: 0.51,
        fy: 0.53,
        icon: Icons.map,
      ),
      MapLocationModel(
        id: '4',
        name: 'Australia',
        fx: 0.83,
        fy: 0.54,
        icon: Icons.flag,
      ),
    ];
  }
}
