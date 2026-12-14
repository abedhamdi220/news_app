import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app2/core/datasource/local_data/preferences_manager.dart';
import 'package:news_app2/core/enums/request_status_enum.dart';
import 'package:news_app2/core/models/user_model.dart';
import 'package:news_app2/features/auth/repo/auth_repo.dart';

import '../../../core/datasource/local_data/user_repository.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this.authRepo) : super(AuthState());
  AuthRepo authRepo;

  Future<void> login({
    required String userName,
    required String password,
  }) async {
    try {
      emit(
        state.copyWith(status: RequestStatusEnum.loading, errorMessage: null),
      );
      final userModel = await authRepo.login(
        userName: userName,
        password: password,
      );
      if (userName != null) {
        emit(
          state.copyWith(
            status: RequestStatusEnum.loaded,
            userModel: userModel,
          ),

        );
        await PreferencesManager().setBool("is_logged_in", true);

      }
    } catch (e) {
      emit(
        state.copyWith(
          status: RequestStatusEnum.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void register({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(state.copyWith(status: RequestStatusEnum.loading, errorMessage: null));

    await Future.delayed(const Duration(seconds: 3));

    final String? error = await UserRepository().signUp(
      name: name,
      email: email,
      password: password,
    );

    if (error != null) {
      emit(
        state.copyWith(status: RequestStatusEnum.error, errorMessage: error),
      );
      return;
    }
    await PreferencesManager().setBool("is_logged_in", true);

    emit(state.copyWith(status: RequestStatusEnum.loaded, errorMessage: null));
  }
}
