import 'package:dartz/dartz.dart';

import '../entities/home_entity.dart';
import '../repositories/home_repository.dart';

class GetHomeData {
  final HomeRepository repository;

  const GetHomeData(this.repository);

  Future<Either<Exception, List<HomeItem>>> call() {
    return repository.getHomeItems();
  }
}
