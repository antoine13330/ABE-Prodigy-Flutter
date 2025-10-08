import 'package:dio/dio.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<UserModel> getSession();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient apiClient;

  AuthRemoteDataSourceImpl(this.apiClient);

  @override
  Future<UserModel> login(String email, String password) async {
    try {
      final response = await apiClient.login(email, password);
      
      if (response.statusCode == 200) {
        // La réponse contient session { user { ... } }
        final sessionData = response.data['session'];
        if (sessionData != null && sessionData['user'] != null) {
          return UserModel.fromJson(sessionData['user'] as Map<String, dynamic>);
        }
        throw const ServerException('Invalid response format');
      } else {
        throw ServerException(response.data['message'] ?? 'Login failed');
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw const AuthException('Invalid credentials');
      }
      throw ServerException(e.message ?? 'Network error');
    }
  }

  @override
  Future<UserModel> getSession() async {
    try {
      final response = await apiClient.getSession();
      
      if (response.statusCode == 200) {
        final sessionData = response.data['session'];
        if (sessionData != null && sessionData['user'] != null) {
          return UserModel.fromJson(sessionData['user'] as Map<String, dynamic>);
        }
        throw const ServerException('No active session');
      } else {
        throw const ServerException('Session check failed');
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw const AuthException('Not authenticated');
      }
      throw ServerException(e.message ?? 'Network error');
    }
  }
}

