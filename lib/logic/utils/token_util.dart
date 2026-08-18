import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'package:bcrypt/bcrypt.dart';

class TokenUtils {
  TokenUtils._();

  static const String appLabel = 'token://com.coolapk.market/dcf01e569c1e3db93a3d0fcf191a622c';
  static const String appId = 'com.coolapk.market';

  static String generateDeviceCode() {
    final random = Random();
    final bytes = List<int>.generate(16, (_) => random.nextInt(256));
    return md5.convert(bytes).toString();
  }

  static String getTokenV2(String deviceCode) {
    final timeStamp = (DateTime.now().millisecondsSinceEpoch ~/ 1000).toString();
    final base64TimeStamp = getBase64(timeStamp);
    final md5TimeStamp = _getMD5(timeStamp);
    final md5DeviceCode = _getMD5(deviceCode);

    final token = '$appLabel?$md5TimeStamp\$$md5DeviceCode&$appId';
    final base64Token = getBase64(token);
    final md5Base64Token = _getMD5(base64Token);
    final md5Token = _getMD5(token);

    final bcryptSalt = '\$2a\$10\$$base64TimeStamp/$md5Token'.substring(0, 31) + 'u';
    final bcryptResult = BCrypt.hashpw(md5Base64Token, bcryptSalt);

    final replacedResult = bcryptResult.replaceRange(0, 3, '\$2y');
    return 'v2${base64Encode(utf8.encode(replacedResult)).replaceAll('=', '')}';
  }

  static String getBase64(String input) {
    return base64Encode(utf8.encode(input)).replaceAll('=', '');
  }

  static String _getMD5(String input) {
    final bytes = utf8.encode(input);
    final digest = md5.convert(bytes);
    return digest.toString().replaceAll('-', '');
  }
}
