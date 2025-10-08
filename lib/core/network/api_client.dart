import 'package:dio/dio.dart';

class ApiClient {
  final Dio _dio;

  ApiClient(this._dio);

  // Auth endpoints
  Future<Response> login(String email, String password) {
    return _dio.post('/api/auth/sign-in', data: {
      'email': email,
      'password': password,
    });
  }

  Future<Response> getSession() {
    return _dio.get('/api/auth/session');
  }

  // User endpoints
  Future<Response> getUserProfile() {
    return _dio.get('/api/account');
  }

  Future<Response> updateUserProfile(Map<String, dynamic> data) {
    return _dio.put('/api/account', data: data);
  }

  // Dashboard / InfluxDB endpoints
  Future<Response> getImportExportData(String addressAlias) {
    return _dio.get('/api/influxdb/buckets/tp_base_energy/plug/getImportExport/$addressAlias');
  }

  Future<Response> getConsumptionData(String addressAlias) {
    return _dio.get('/api/influxdb/buckets/tp_base_energy/plug/getConso/$addressAlias');
  }

  Future<Response> getSolarPowerData(String addressAlias) {
    return _dio.get('/api/influxdb/buckets/tp_base_energy/plug/getSolarPower/$addressAlias');
  }

  Future<Response> getPlugs(String addressAlias) {
    return _dio.get('/api/influxdb/buckets/tp_base_energy/plug/getPlugs/$addressAlias');
  }

  // Addresses endpoints
  Future<Response> getAllAddresses() {
    return _dio.get('/api/prisma/address/getAllAddress');
  }

  // Devices endpoints
  Future<Response> getAddressPlugsWithData(String addressAlias) {
    return _dio.get('/api/prisma/devices/plugs/getAddressPlugsWithInfluxDatas/$addressAlias');
  }

  // Stripe endpoints
  Future<Response> getIbans() {
    return _dio.get('/api/stripe/ibans');
  }

  Future<Response> setupSepa(Map<String, dynamic> data) {
    return _dio.post('/api/user/setup-sepa', data: data);
  }

  // Notifications endpoints
  Future<Response> getNotifications() {
    return _dio.get('/api/notifications');
  }

  Future<Response> approveNotification(String id) {
    return _dio.post('/api/notifications/$id/approve');
  }

  Future<Response> rejectNotification(String id) {
    return _dio.post('/api/notifications/$id/reject');
  }
}

