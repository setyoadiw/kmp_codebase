import 'package:flutter_clean_architecture/data/network/api_service.dart';
import 'package:flutter_clean_architecture/data/models/auth_dto.dart';

abstract class AuthRemoteDataSource {
  Future<AuthResponseDto> login(String email, String password);
  Future<AuthResponseDto> register(String name, String email, String password);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiService _apiService;

  AuthRemoteDataSourceImpl(this._apiService);

  @override
  Future<AuthResponseDto> login(String email, String password) async {
    final request = LoginRequestDto(email: email, password: password);
    return await _apiService.login(request);
  }

  @override
  Future<AuthResponseDto> register(String name, String email, String password) async {
    final request = RegisterRequestDto(name: name, email: email, password: password);
    return await _apiService.register(request);
  }
}