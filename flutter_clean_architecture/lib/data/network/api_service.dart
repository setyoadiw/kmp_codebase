import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:flutter_clean_architecture/data/models/auth_dto.dart';

part 'api_service.g.dart';

@RestApi()
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  @POST('/auth/login')
  Future<AuthResponseDto> login(@Body() LoginRequestDto loginRequest);

  @POST('/auth/register')
  Future<AuthResponseDto> register(@Body() RegisterRequestDto registerRequest);
}