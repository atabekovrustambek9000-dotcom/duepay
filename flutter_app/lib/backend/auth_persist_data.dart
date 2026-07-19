import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'auth_data.dart';

const String authPersistData = 'authPersistData';

class AuthPersistData {
  static const FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  Future<void> setAuthData(AuthData authData) async {
    await _secureStorage.write(
      key: authPersistData,
      value: jsonEncode(authData.toJson()),
    );
  }

  Future<AuthData> getAuthData() async {
    String? authDataJson = await _secureStorage.read(key: authPersistData);

    if (authDataJson == null) throw Exception('not authenticated');
    return AuthData.fromJson(jsonDecode(authDataJson));
  }

  Future<void> deleteAuthData() async {
    await _secureStorage.delete(key: authPersistData);
  }
}
