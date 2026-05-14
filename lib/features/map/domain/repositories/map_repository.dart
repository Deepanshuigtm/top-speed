import 'package:dartz/dartz.dart';

import '../entities/map_location.dart';

abstract class MapRepository {
  Future<Either<Exception, List<MapLocation>>> getLocations();
}
