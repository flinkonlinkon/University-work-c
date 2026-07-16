import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Wraps [FlutterSecureStorage] for anything sensitive: refresh tokens,
/// device keys, biometric flags. Never store plain chat content here —
/// use the Hive-backed local cache for that instead.
class SecureStorageService {
  SecureStorageService({FlutterSecureStorage? storage})
      : _storage = storage ??
            const FlutterSecureStorage(
              aOptions: AndroidOptions(encryptedSharedPreferences: true),
              iOptions: IOSOptions(
                accessibility: KeychainAccessibility.first_unlock,
              ),
            );

  final FlutterSecureStorage _storage;

  static const _kDeviceIdKey = 'device_id';
  static const _kLastUserIdKey = 'last_user_id';
  static const _kBiometricEnabledKey = 'biometric_enabled';

  Future<void> write(String key, String value) => _storage.write(key: key, value: value);

  Future<String?> read(String key) => _storage.read(key: key);

  Future<void> delete(String key) => _storage.delete(key: key);

  Future<void> deleteAll() => _storage.deleteAll();

  Future<void> setDeviceId(String id) => write(_kDeviceIdKey, id);
  Future<String?> getDeviceId() => read(_kDeviceIdKey);

  Future<void> setLastUserId(String id) => write(_kLastUserIdKey, id);
  Future<String?> getLastUserId() => read(_kLastUserIdKey);

  Future<void> setBiometricEnabled(bool enabled) =>
      write(_kBiometricEnabledKey, enabled.toString());

  Future<bool> isBiometricEnabled() async =>
      (await read(_kBiometricEnabledKey)) == 'true';
}
