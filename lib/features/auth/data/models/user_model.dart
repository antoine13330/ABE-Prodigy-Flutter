import '../../domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.email,
    required super.name,
    required super.roles,
    super.profilePicture,
    super.stripeCustomerId,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
      roles: (json['roles'] as List<dynamic>).map((e) => e as String).toList(),
      profilePicture: json['profilePicture'] as String?,
      stripeCustomerId: json['stripeCustomerId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'roles': roles,
      'profilePicture': profilePicture,
      'stripeCustomerId': stripeCustomerId,
    };
  }

  User toEntity() {
    return User(
      id: id,
      email: email,
      name: name,
      roles: roles,
      profilePicture: profilePicture,
      stripeCustomerId: stripeCustomerId,
    );
  }
}

