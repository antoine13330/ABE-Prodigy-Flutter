import 'package:equatable/equatable.dart';

class Device extends Equatable {
  final String id;
  final String name;
  final String type;
  final bool isOnline;
  final double? currentPower;
  final String? roomId;

  const Device({
    required this.id,
    required this.name,
    required this.type,
    required this.isOnline,
    this.currentPower,
    this.roomId,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        type,
        isOnline,
        currentPower,
        roomId,
      ];
}

