import 'package:news_app2/core/datasource/local_data/user_repository.dart';
import 'package:news_app2/core/datasource/remote_data/api_config.dart';
import 'package:news_app2/core/models/user_model.dart';

import '../../../core/datasource/remote_data/api_service.dart';

class AuthRepo {
  AuthRepo(this.apiService);

  final ApiService apiService;

  Future<UserModel?> login({
    required String userName,
    required String password,
  }) async {
    final response = await apiService.post(
      ApiConfig.login,
      ApiConfig.authBaseUrl,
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
