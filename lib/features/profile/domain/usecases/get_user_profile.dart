import 'package:dartz/dartz.dart';

import '../entities/user_profile.dart';
import '../repositories/profile_repository.dart';

class GetUserProfile {
  final ProfileRepository repository;

  const GetUserProfile(this.repository);

  Future<Either<Exception, UserProfile>> call() =>
      repository.getUserProfile();
}
