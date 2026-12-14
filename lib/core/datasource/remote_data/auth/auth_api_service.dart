import 'dart:convert';
import 'package:news_app2/core/datasource/remote_data/auth/auth_dio_config.dart';



abstract class AuthBaseApiService {
  Future<dynamic> post(String endpoint, {Map<String, dynamic>? body});
}

class AuthApiService extends AuthBaseApiService {
  final dio = AuthDioConfig.createDio();

  @override
  Future<dynamic> post(String endpoint, {Map<String, dynamic>? body}) async {
    try {
      final  response = await dio.post(
        endpoint,
        data:jsonEncode(body) ,
      );

      final responseBody = response.data as Map<String, dynamic>;

      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return responseBody;
      } else {
        throw Exception(responseBody["message"] ?? "Failed To load Data");
      }
    } catch (e) {
      throw Exception("Failed To load Data");
    }
  }
}
