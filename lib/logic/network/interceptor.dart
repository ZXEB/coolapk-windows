import 'package:dio/dio.dart';
import 'api.dart';
import '../utils/token_util.dart';
import '../utils/storage_util.dart';

class ApiInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final deviceCode = StorageUtil.deviceCode;
    final token = TokenUtils.getTokenV2(deviceCode);

    options.headers['User-Agent'] = ApiConstants.userAgent;
    options.headers['X-Requested-With'] = 'XMLHttpRequest';
    options.headers['X-Sdk-Int'] = ApiConstants.sdkInt;
    options.headers['X-Sdk-Locale'] = 'zh-CN';
    options.headers['X-App-Id'] = ApiConstants.appId;
    options.headers['X-App-Token'] = token;
    options.headers['X-App-Version'] = ApiConstants.appVersion;
    options.headers['X-App-Code'] = ApiConstants.appCode;
    options.headers['X-Api-Version'] = ApiConstants.apiVersion;
    options.headers['X-App-Device'] = deviceCode;
    options.headers['X-Dark-Mode'] = '0';
    options.headers['X-App-Channel'] = 'coolapk';
    options.headers['X-App-Mode'] = 'universal';
    options.headers['X-App-Supported'] = ApiConstants.appCode;

    if (StorageUtil.isLogin) {
      options.headers['Cookie'] =
          'uid=${StorageUtil.userUid}; username=${StorageUtil.userName}; token=${StorageUtil.userToken}';
    } else if (StorageUtil.cookie.isNotEmpty) {
      options.headers['Cookie'] = StorageUtil.cookie;
    }

    handler.next(options);
  }
}
