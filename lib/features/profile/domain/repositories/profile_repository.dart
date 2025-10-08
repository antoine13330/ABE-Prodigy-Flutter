import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/profile.dart';

abstract class ProfileRepository {
  Future<Either<Failure, Profile>> getUserProfile();
  Future<Either<Failure, Profile>> updateUserProfile(Map<String, dynamic> data);
}

