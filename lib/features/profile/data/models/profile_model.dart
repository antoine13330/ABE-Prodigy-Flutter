import '../../domain/entities/profile.dart';

class ProfileModel extends Profile {
  const ProfileModel({
    required super.id,
    required super.email,
    required super.name,
    super.profilePicture,
    super.stripeCustomerId,
    required super.roles,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
      profilePicture: json['profilePicture'] as String?,
      stripeCustomerId: json['stripeCustomerId'] as String?,
      roles: (json['roles'] as List<dynamic>).map((e) => e as String).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'profilePicture': profilePicture,
      'stripeCustomerId': stripeCustomerId,
      'roles': roles,
    };
  }

  Profile toEntity() {
    return Profile(
      id: id,
      email: email,
      name: name,
      profilePicture: profilePicture,
      stripeCustomerId: stripeCustomerId,
      roles: roles,
    );
  }
}

