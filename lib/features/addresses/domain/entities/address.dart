import 'package:equatable/equatable.dart';

class Address extends Equatable {
  final String id;
  final String alias;
  final String street;
  final String city;
  final String postalCode;
  final double? latitude;
  final double? longitude;

  const Address({
    required this.id,
    required this.alias,
    required this.street,
    required this.city,
    required this.postalCode,
    this.latitude,
    this.longitude,
  });

  @override
  List<Object?> get props => [
        id,
        alias,
        street,
        city,
        postalCode,
        latitude,
        longitude,
      ];
}

