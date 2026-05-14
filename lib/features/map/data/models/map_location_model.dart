import 'package:flutter/material.dart';

import '../../domain/entities/map_location.dart';

class MapLocationModel extends MapLocation {
  const MapLocationModel({
    required super.id,
    required super.name,
    required super.fx,
    required super.fy,
    required super.icon,
  });

  factory MapLocationModel.fromJson(Map<String, dynamic> json) {
    return MapLocationModel(
      id: json['id'] as String,
      name: json['name'] as String,
      fx: (json['fx'] as num).toDouble(),
      fy: (json['fy'] as num).toDouble(),
      icon: Icons.location_on,
    );
  }
}
