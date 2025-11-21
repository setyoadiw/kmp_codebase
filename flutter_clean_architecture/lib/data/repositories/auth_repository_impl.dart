import 'package:flutter_clean_architecture/domain/repositories/auth_repository.dart';
import 'package:flutter_clean_architecture/domain/models/user.dart';
import 'package:flutter_clean_architecture/data/data_sources/auth_remote_data_source.dart';
import 'package:flutter_clean_architecture/core/utils/resource.dart';
import 'package:flutter_clean_architecture/core/utils/network_bound_resource.dart';
import 'package:flutter_clean_architecture/data/models/auth_dto.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;

  AuthRepositoryImpl(this._remoteDataSource);

  @override
  Future<Resource<User>> login(String email, String password) async {
    return await LoginNetworkBoundResource(
      email: email,
      password: password,
      remoteDataSource: _remoteDataSource,
    ).build();
  }

  @override
  Future<Resource<User>> register(String name, String email, String password) async {
    return await RegisterNetworkBoundResource(
      name: name,
      email: email,
      password: password,
      remoteDataSource: _remoteDataSource,
    ).build();
  }
}

class LoginNetworkBoundResource extends NetworkBoundResource<User, AuthResponseDto> {
  final String email;
  final String password;
  final AuthRemoteDataSource remoteDataSource;

  LoginNetworkBoundResource({
    required this.email,
    required this.password,
    required this.remoteDataSource,
  });

  @override
  Future<User?> fetchFromCache() async {
    // In a real app, you would fetch from local storage
    return null;
  }

  @override
  Future<AuthResponseDto> fetchFromNetwork() async {
    return await remoteDataSource.login(email, password);
  }

  @override
  bool shouldFetch(User? data) {
    // Always fetch from network for login
    return true;
  }

  @override
  User convertNetworkResult(AuthResponseDto networkResult) {
    // In a real app, you would store tokens and return user data
    return const User(id: '1', email: 'test@example.com', name: 'Test User');
  }

  @override
  Future<void> saveToCache(User data) async {
    // In a real app, you would save user data to local storage
  }
}

class RegisterNetworkBoundResource extends NetworkBoundResource<User, AuthResponseDto> {
  final String name;
  final String email;
  final String password;
  final AuthRemoteDataSource remoteDataSource;

  RegisterNetworkBoundResource({
    required this.name,
    required this.email,
    required this.password,
    required this.remoteDataSource,
  });

  @override
  Future<User?> fetchFromCache() async {
    // In a real app, you would fetch from local storage
    return null;
  }

  @override
  Future<AuthResponseDto> fetchFromNetwork() async {
    return await remoteDataSource.register(name, email, password);
  }

  @override
  bool shouldFetch(User? data) {
    // Always fetch from network for registration
    return true;
  }

  @override
  User convertNetworkResult(AuthResponseDto networkResult) {
    // In a real app, you would store tokens and return user data
    return User(id: '2', email: email, name: name);
  }

  @override
  Future<void> saveToCache(User data) async {
    // In a real app, you would save user data to local storage
  }
}