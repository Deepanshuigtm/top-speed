import 'package:dartz/dartz.dart';

import '../../../../core/network/exceptions.dart';
import '../../domain/entities/map_location.dart';
import '../../domain/repositories/map_repository.dart';
import '../datasources/map_remote_datasource.dart';

class MapRepositoryImpl implements MapRepository {
  final MapRemoteDataSource _dataSource;

  const MapRepositoryImpl(this._dataSource);

  @override
  Future<Either<Exception, List<MapLocation>>> getLocations() async {
    try {
      final result = await _dataSource.getLocations();
      return Right(result);
    } on ServerException catch (e) {
      return Left(e);
    } on NetworkException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ServerException(message: e.toString()));
    }
  }
}
