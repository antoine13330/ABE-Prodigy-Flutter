import '../../domain/entities/consumption_data.dart';

class ConsumptionDataModel extends ConsumptionData {
  const ConsumptionDataModel({
    required super.timestamp,
    required super.importValue,
    required super.exportValue,
  });

  factory ConsumptionDataModel.fromJson(Map<String, dynamic> json) {
    return ConsumptionDataModel(
      timestamp: DateTime.parse(json['_time'] as String),
      importValue: (json['import'] as num?)?.toDouble() ?? 0.0,
      exportValue: (json['export'] as num?)?.toDouble() ?? 0.0,
    );
  }

  ConsumptionData toEntity() {
    return ConsumptionData(
      timestamp: timestamp,
      importValue: importValue,
      exportValue: exportValue,
    );
  }
}

class DashboardDataModel extends DashboardData {
  const DashboardDataModel({
    required super.data,
    required super.totalImport,
    required super.totalExport,
    required super.currentPower,
  });

  factory DashboardDataModel.fromJson(Map<String, dynamic> json) {
    final dataList = json['datas'] as List<dynamic>? ?? [];
    final consumptionData = dataList
        .map((item) => ConsumptionDataModel.fromJson(item as Map<String, dynamic>))
        .toList();

    double totalImport = 0;
    double totalExport = 0;
    double currentPower = 0;

    if (consumptionData.isNotEmpty) {
      totalImport = consumptionData.fold(0, (sum, item) => sum + item.importValue);
      totalExport = consumptionData.fold(0, (sum, item) => sum + item.exportValue);
      currentPower = consumptionData.last.importValue - consumptionData.last.exportValue;
    }

    return DashboardDataModel(
      data: consumptionData,
      totalImport: totalImport,
      totalExport: totalExport,
      currentPower: currentPower,
    );
  }

  DashboardData toEntity() {
    return DashboardData(
      data: data,
      totalImport: totalImport,
      totalExport: totalExport,
      currentPower: currentPower,
    );
  }
}

