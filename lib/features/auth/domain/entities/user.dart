import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String id;
  final String email;
  final String name;
  final List<String> roles;
  final String? profilePicture;
  final String? stripeCustomerId;

  const User({
    required this.id,
    required this.email,
    required this.name,
    required this.roles,
    this.profilePicture,
    this.stripeCustomerId,
  });

  @override
  List<Object?> get props => [
        id,
        email,
        name,
        roles,
        profilePicture,
        stripeCustomerId,
      ];
}

