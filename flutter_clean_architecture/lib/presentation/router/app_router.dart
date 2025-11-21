import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import 'package:flutter_clean_architecture/presentation/blocs/auth/auth_bloc.dart';
import 'package:flutter_clean_architecture/presentation/pages/login_page.dart';
import 'package:flutter_clean_architecture/presentation/pages/register_page.dart';

class AppRouter {
  late final GoRouter router;

  AppRouter() {
    router = GoRouter(
      initialLocation: '/login',
      routes: [
        GoRoute(
          path: '/login',
          name: 'login',
          builder: (context, state) => BlocProvider<AuthBloc>(
            create: (context) => GetIt.instance<AuthBloc>(),
            child: const LoginPage(),
          ),
        ),
        GoRoute(
          path: '/register',
          name: 'register',
          builder: (context, state) => BlocProvider<AuthBloc>(
            create: (context) => GetIt.instance<AuthBloc>(),
            child: const RegisterPage(),
          ),
        ),
      ],
    );
  }
}