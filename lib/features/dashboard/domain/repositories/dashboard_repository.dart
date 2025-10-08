import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/consumption_data.dart';

abstract class DashboardRepository {
  Future<Either<Failure, DashboardData>> getConsumptionData(String addressAlias);
}

