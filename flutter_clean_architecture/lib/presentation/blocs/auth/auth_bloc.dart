import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter_clean_architecture/domain/repositories/auth_repository.dart';
import 'package:flutter_clean_architecture/domain/models/user.dart';
import 'package:flutter_clean_architecture/core/utils/resource.dart';

part 'auth_bloc.freezed.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;

  AuthBloc(this.authRepository) : super(const AuthState.initial()) {
    on<_Login>((event, emit) async {
      emit(const AuthState.loading());
      final result = await authRepository.login(event.email, event.password);
      
      switch (result) {
        case Success<User>():
          emit(AuthState.loginSuccess(result.data));
        case Error<User>():
          emit(AuthState.error(result.failure.message));
        case Loading<User>():
          emit(const AuthState.loading());
      }
    });

    on<_Register>((event, emit) async {
      emit(const AuthState.loading());
      final result = await authRepository.register(event.name, event.email, event.password);
      
      switch (result) {
        case Success<User>():
          emit(AuthState.registerSuccess(result.data));
        case Error<User>():
          emit(AuthState.error(result.failure.message));
        case Loading<User>():
          emit(const AuthState.loading());
      }
    });
  }
}

@freezed
class AuthEvent with _$AuthEvent {
  const factory AuthEvent.login({
    required String email,
    required String password,
  }) = _Login;
  
  const factory AuthEvent.register({
    required String name,
    required String email,
    required String password,
  }) = _Register;
}

@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = _Initial;
  const factory AuthState.loading() = _Loading;
  const factory AuthState.loginSuccess(User user) = _LoginSuccess;
  const factory AuthState.registerSuccess(User user) = _RegisterSuccess;
  const factory AuthState.error(String message) = _Error;
}