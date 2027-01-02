import 'package:hw1/auth/domain/repo/auth_repo.dart';
import 'package:hw1/core/di/services/local_storage_service.dart';
import 'package:hw1/core/di/services/secure_storage_service.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class LoginUseCase {
  const LoginUseCase({
    required this.repo,
    required this.secureStorage,
    required this.localStorage,
  });

  final AuthRepo repo;
  final SecureStorageService secureStorage;
  final LocalStorageService localStorage;

  Future<void> call({
    required String username,
    required String password,
  }) async {
    final String token = await repo.login(
      username: username,
      password: password,
    );

    await secureStorage.saveToken(token);
    await localStorage.setAuthorized(true);
  }
}
