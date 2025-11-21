import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';

import 'package:flutter_clean_architecture/data/data_sources/auth_remote_data_source.dart';
import 'package:flutter_clean_architecture/data/repositories/auth_repository_impl.dart';
import 'package:flutter_clean_architecture/domain/repositories/auth_repository.dart';
import 'package:flutter_clean_architecture/presentation/blocs/auth/auth_bloc.dart';

final getIt = GetIt.instance;

Future<void> init() async {
  // External
  getIt.registerSingleton<Dio>(Dio());

  // Data sources
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(getIt()),
  );

  // Repository
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(getIt()),
  );

  // BLoCs
  getIt.registerFactory<AuthBloc>(
    () => AuthBloc(getIt()),
  );
}