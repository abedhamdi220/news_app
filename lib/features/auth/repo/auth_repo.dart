import 'package:news_app2/core/datasource/local_data/user_repository.dart';
import 'package:news_app2/core/datasource/remote_data/auth/auth_api_config.dart';
import 'package:news_app2/core/datasource/remote_data/auth/auth_api_service.dart';
import 'package:news_app2/core/models/user_model.dart';


class AuthRepo {
  AuthRepo(this.apiService);

  final AuthApiService apiService;

  Future<UserModel?> login({
    required String userName,
    required String password,
  }) async {
    final response = await apiService.post(
      AuthApiConfig.login,
      body: {"username": userName, "password": password, "expiresInMins": 30},
    );
    UserModel model = UserModel.fromAuthResponse(response, userName);
    await _saveUser(model);
    return (model);
  }

  Future<void> _saveUser(UserModel model) async {
    await UserRepository().saveUser(model);
  }
}
