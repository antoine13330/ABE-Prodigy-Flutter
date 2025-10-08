import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_data_source.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, User>> login(String email, String password) async {
    try {
      final userModel = await remoteDataSource.login(email, password);
      
      // Sauvegarder l'utilisateur localement
      await localDataSource.saveUser(userModel);
      
      // Note: Le token est géré via les cookies dans l'API Next.js
      // Pour une vraie app mobile, il faudrait récupérer et sauvegarder le token
      
      return Right(userModel.toEntity());
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await localDataSource.deleteAuthToken();
      await localDataSource.deleteUser();
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, User?>> checkAuthStatus() async {
    try {
      // Vérifier d'abord si on a un utilisateur en cache
      final cachedUser = await localDataSource.getUser();
      if (cachedUser == null) {
        return const Right(null);
      }

      // Vérifier avec le serveur que la session est toujours valide
      try {
        final userModel = await remoteDataSource.getSession();
        await localDataSource.saveUser(userModel);
        return Right(userModel.toEntity());
      } on AuthException {
        // Session invalide, nettoyer le cache
        await localDataSource.deleteAuthToken();
        await localDataSource.deleteUser();
        return const Right(null);
      }
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, User>> getCurrentUser() async {
    try {
      final cachedUser = await localDataSource.getUser();
      if (cachedUser == null) {
        return const Left(AuthFailure('No user found'));
      }
      return Right(cachedUser.toEntity());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }
}

