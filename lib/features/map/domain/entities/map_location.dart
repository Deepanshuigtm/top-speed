import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class MapLocation extends Equatable {
  final String id;
  final String name;
  final double fx; // normalized x position (0.0–1.0)
  final double fy; // normalized y position (0.0–1.0)
  final IconData icon;

  const MapLocation({
    required this.id,
    required this.name,
    required this.fx,
    required this.fy,
    required this.icon,
  });

  @override
  List<Object?> get props => [id, name, fx, fy];
}
