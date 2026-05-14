import '../../domain/entities/auth_credentials.dart';

class AuthCredentialsModel extends AuthCredentials {
  const AuthCredentialsModel({required super.email, required super.password});

  factory AuthCredentialsModel.fromEntity(AuthCredentials entity) {
    return AuthCredentialsModel(
      email: entity.email,
      password: entity.password,
    );
  }

  Map<String, dynamic> toJson() => {
        'email': email,
        'password': password,
      };
}
