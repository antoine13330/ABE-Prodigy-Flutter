import 'package:dio/dio.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/consumption_data_model.dart';

abstract class DashboardRemoteDataSource {
  Future<DashboardDataModel> getConsumptionData(String addressAlias);
}

class DashboardRemoteDataSourceImpl implements DashboardRemoteDataSource {
  final ApiClient apiClient;

  DashboardRemoteDataSourceImpl(this.apiClient);

  @override
  Future<DashboardDataModel> getConsumptionData(String addressAlias) async {
    try {
      final response = await apiClient.getImportExportData(addressAlias);
      
      if (response.statusCode == 200 && response.data['success'] == true) {
        return DashboardDataModel.fromJson(response.data as Map<String, dynamic>);
      } else {
        throw ServerException(response.data['error'] ?? 'Failed to fetch data');
      }
    } on DioException catch (e) {
      throw ServerException(e.message ?? 'Network error');
    }
  }
}

