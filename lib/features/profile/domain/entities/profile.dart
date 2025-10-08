import 'package:equatable/equatable.dart';

class Profile extends Equatable {
  final String id;
  final String email;
  final String name;
  final String? profilePicture;
  final String? stripeCustomerId;
  final List<String> roles;

  const Profile({
    required this.id,
    required this.email,
    required this.name,
    this.profilePicture,
    this.stripeCustomerId,
    required this.roles,
  });

  @override
  List<Object?> get props => [
        id,
        email,
        name,
        profilePicture,
        stripeCustomerId,
        roles,
      ];
}

