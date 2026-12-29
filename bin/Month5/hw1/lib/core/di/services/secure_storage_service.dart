import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class SecureStorageService {
  const SecureStorageService({required this.storage});

  final FlutterSecureStorage storage;

  Future<void> clearAll() async {
    await storage.deleteAll();
  }
}
