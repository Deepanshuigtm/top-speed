import 'package:dartz/dartz.dart';

import '../entities/map_location.dart';
import '../repositories/map_repository.dart';

class GetMapLocations {
  final MapRepository repository;

  const GetMapLocations(this.repository);

  Future<Either<Exception, List<MapLocation>>> call() {
    return repository.getLocations();
  }
}
