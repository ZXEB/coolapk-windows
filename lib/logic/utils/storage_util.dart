import 'dart:io';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'token_util.dart';

class StorageUtil {
  StorageUtil._();

  static late Box _box;

  static const String keyDeviceCode = 'device_code';
  static const String keyUserUid = 'user_uid';
  static const String keyUserName = 'user_name';
  static const String keyUserToken = 'user_token';
  static const String keyCookie = 'cookie';

  static Future<void> init() async {
    Directory? dir;
    try {
      dir = await getApplicationSupportDirectory();
    } catch (_) {}
    if (dir != null) {
      await Hive.initFlutter(dir.path);
    } else {
      await Hive.initFlutter();
    }
    _box = await Hive.openBox('ember_coolapk_storage');

    if (deviceCode.isEmpty) {
      await _box.put(keyDeviceCode, TokenUtils.generateDeviceCode());
    }
  }

  static String get deviceCode => _box.get(keyDeviceCode, defaultValue: '') as String;
  static String get userUid => _box.get(keyUserUid, defaultValue: '') as String;
  static String get userName => _box.get(keyUserName, defaultValue: '') as String;
  static String get userToken => _box.get(keyUserToken, defaultValue: '') as String;
  static String get cookie => _box.get(keyCookie, defaultValue: '') as String;

  static bool get isLogin => userUid.isNotEmpty && userToken.isNotEmpty;

  static Future<void> saveLogin({
    required String uid,
    required String username,
    required String token,
  }) async {
    await _box.put(keyUserUid, uid);
    await _box.put(keyUserName, username);
    await _box.put(keyUserToken, token);
  }

  static Future<void> logout() async {
    await _box.delete(keyUserUid);
    await _box.delete(keyUserName);
    await _box.delete(keyUserToken);
    await _box.delete(keyCookie);
  }
}
