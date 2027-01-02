import 'package:hw1/auth/data/data_source/auth_remote_data_source.dart';
import 'package:hw1/auth/domain/repo/auth_repo.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRepo)
class AuthRepoImpl implements AuthRepo {
  const AuthRepoImpl({required this.dataSource});

  final AuthRemoteDataSource dataSource;

  @override
  Future<String> login({
    required String username,
    required String password,
  }) async {
    return await dataSource.login(
      username: username,
      password: password,
    );
  }
}
