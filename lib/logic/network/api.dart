class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://api.coolapk.com';
  static const String base2Url = 'https://api2.coolapk.com';
  static const String accountUrl = 'https://account.coolapk.com';

  // 首页
  static const String homeFeed = '$base2Url/v6/main/indexV8';

  // 通用列表: 通过 url 参数指定数据源
  static const String dataList = '$baseUrl/v6/page/dataList';

  // 动态
  static const String feedDetail = '$baseUrl/v6/feed/detail';
  static const String feedReplyList = '$base2Url/v6/feed/replyList';

  // 酷图
  static const String pictureList = '$baseUrl/v6/picture/list';

  // 搜索 (type: feed/app/user/topic/dyh)
  static const String search = '$baseUrl/v6/search';

  // 用户
  static const String userProfile = '$baseUrl/v6/user/profile';
  static const String userFeedList = '$baseUrl/v6/user/feedList';

  // 应用
  static const String apkHotList = '$baseUrl/v6/apk/hotList';
  static const String apkDetail = '$baseUrl/v6/apk/detail';

  // 问答
  static const String questionList = '$baseUrl/v6/question/list';

  // 话题
  static const String tagDetail = '$baseUrl/v6/topic/tagDetail';

  // 看看号
  static const String dyhList = '$baseUrl/v6/dyh/list';
  static const String dyhArticleList = '$baseUrl/v6/dyhArticle/list';

  // 数据中心源 (dataList url 参数)
  static const String feedHotList = '/feed/hotList';
  static const String feedDigestList = '/feed/digestList';

  static const String appId = 'com.coolapk.market';
  static const String appVersion = '13.4.1';
  static const String appCode = '2312121';
  static const String apiVersion = '13';
  static const String sdkInt = '33';
  static const String userAgent = 'Dalvik/2.1.0 (Linux; U; Android 13; 22081212C Build/TKQ1.220829.002) (#Build; Xiaomi; 22081212C; TKQ1.220829.002; 13) +CoolMarket/13.4.1-2312121';
}