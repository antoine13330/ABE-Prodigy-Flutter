import 'package:equatable/equatable.dart';

class ConsumptionData extends Equatable {
  final DateTime timestamp;
  final double importValue;
  final double exportValue;

  const ConsumptionData({
    required this.timestamp,
    required this.importValue,
    required this.exportValue,
  });

  @override
  List<Object> get props => [timestamp, importValue, exportValue];
}

class DashboardData extends Equatable {
  final List<ConsumptionData> data;
  final double totalImport;
  final double totalExport;
  final double currentPower;

  const DashboardData({
    required this.data,
    required this.totalImport,
    required this.totalExport,
    required this.currentPower,
  });

  @override
  List<Object> get props => [data, totalImport, totalExport, currentPower];
}

