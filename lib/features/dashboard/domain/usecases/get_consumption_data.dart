import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/consumption_data.dart';
import '../repositories/dashboard_repository.dart';

class GetConsumptionData {
  final DashboardRepository repository;

  GetConsumptionData(this.repository);

  Future<Either<Failure, DashboardData>> call(String addressAlias) async {
    return await repository.getConsumptionData(addressAlias);
  }
}

