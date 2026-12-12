import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../core/config/app_config.dart';

/// Read flags that survive an app restart.
abstract interface class NoticesLocalDataSource {
  Future<Map<String, bool>> readFlags();

  Future<void> writeFlags(Map<String, bool> flags);

  Future<void> clear();
}

class SecureNoticesLocalDataSource implements NoticesLocalDataSource {
  SecureNoticesLocalDataSource(this._storage);

  final FlutterSecureStorage _storage;

  @override
  Future<Map<String, bool>> readFlags() async {
    final raw = await _storage.read(key: AppConfig.readFlagsStorageKey);
    if (raw == null || raw.isEmpty) return <String, bool>{};

    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return <String, bool>{};
      return decoded.map(
        (key, value) => MapEntry(key, value is bool ? value : false),
      );
    } on FormatException {
      return <String, bool>{};
    }
  }

  @override
  Future<void> writeFlags(Map<String, bool> flags) => _storage.write(
    key: AppConfig.readFlagsStorageKey,
    value: jsonEncode(flags),
  );

  @override
  Future<void> clear() => _storage.delete(key: AppConfig.readFlagsStorageKey);
}
