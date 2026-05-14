import '../../../../core/network/dio_client.dart';
import '../../../../core/network/endpoints.dart';
import '../models/auth_model.dart';

abstract class AuthRemoteDataSource {
  Future<bool> login(AuthCredentialsModel credentials);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient _client;

  const AuthRemoteDataSourceImpl(this._client);

  @override
  Future<bool> login(AuthCredentialsModel credentials) async {
    await _client.post(
      Endpoints.home, // Replace with auth endpoint when available
      data: credentials.toJson(),
    );
    return true;
  }
}
