import 'package:dartz/dartz.dart';

import '../entities/home_entity.dart';

abstract class HomeRepository {
  Future<Either<Exception, List<HomeItem>>> getHomeItems();
}
