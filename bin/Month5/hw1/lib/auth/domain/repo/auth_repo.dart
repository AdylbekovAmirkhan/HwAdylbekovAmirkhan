abstract class AuthRepo {
  Future<String> login({
    required String username,
    required String password,
  });
}
