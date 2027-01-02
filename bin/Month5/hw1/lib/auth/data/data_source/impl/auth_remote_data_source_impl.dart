import 'package:dio/dio.dart';
import 'package:hw1/auth/data/data_source/auth_remote_data_source.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl({required this.dio});

  final Dio dio;

  @override
  Future<String> login({
    required String username,
    required String password,
  }) async {
    final response = await dio.post(
      'https://dummyjson.com/auth/login',
      data: {
        'username': username,
        'password': password,
      },
    );

    return response.data['accessToken'] as String;
  }
}
