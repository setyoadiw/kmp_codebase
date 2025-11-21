import 'package:flutter_clean_architecture/core/utils/resource.dart';
import 'package:flutter_clean_architecture/domain/models/user.dart';

abstract class AuthRepository {
  Future<Resource<User>> login(String email, String password);
  Future<Resource<User>> register(String name, String email, String password);
}