import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../core/error/exceptions.dart';
import '../models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> saveAuthToken(String token);
  Future<String?> getAuthToken();
  Future<void> deleteAuthToken();
  Future<void> saveUser(UserModel user);
  Future<UserModel?> getUser();
  Future<void> deleteUser();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final FlutterSecureStorage secureStorage;

  AuthLocalDataSourceImpl(this.secureStorage);

  @override
  Future<void> saveAuthToken(String token) async {
    try {
      await secureStorage.write(key: 'auth_token', value: token);
    } catch (e) {
      throw CacheException(e.toString());
    }
  }

  @override
  Future<String?> getAuthToken() async {
    try {
      return await secureStorage.read(key: 'auth_token');
    } catch (e) {
      throw CacheException(e.toString());
    }
  }

  @override
  Future<void> deleteAuthToken() async {
    try {
      await secureStorage.delete(key: 'auth_token');
    } catch (e) {
      throw CacheException(e.toString());
    }
  }

  @override
  Future<void> saveUser(UserModel user) async {
    try {
      final userJson = jsonEncode(user.toJson());
      await secureStorage.write(key: 'user_data', value: userJson);
    } catch (e) {
      throw CacheException(e.toString());
    }
  }

  @override
  Future<UserModel?> getUser() async {
    try {
      final userJson = await secureStorage.read(key: 'user_data');
      if (userJson == null) return null;
      
      final userMap = jsonDecode(userJson) as Map<String, dynamic>;
      return UserModel.fromJson(userMap);
    } catch (e) {
      throw CacheException(e.toString());
    }
  }

  @override
  Future<void> deleteUser() async {
    try {
      await secureStorage.delete(key: 'user_data');
    } catch (e) {
      throw CacheException(e.toString());
    }
  }
}

