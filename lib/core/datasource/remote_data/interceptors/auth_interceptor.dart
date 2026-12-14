import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_app2/core/datasource/local_data/preferences_manager.dart';
import 'package:news_app2/core/datasource/local_data/user_repository.dart';
import 'package:news_app2/features/auth/login_screen.dart';
import 'package:news_app2/main.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final String? token = UserRepository().getUser()?.accessToken;
    if (token != null) {
      options.headers["Authorization"] = "Bearer $token";
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      final BuildContext context = navigateKey.currentContext!;
      PreferencesManager().clear();
      UserRepository().delete();
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (BuildContext context) {
            return LoginScreen();
          },
        ),
        (route) => false,
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Session Expire ,Please Login Again")),
      );
    }
    handler.next(err);
  }
}
