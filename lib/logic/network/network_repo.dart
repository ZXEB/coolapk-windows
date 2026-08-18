import '../models/apk_model.dart';
import 'api.dart';
import 'request.dart';
import '../models/feed_model.dart';

class NetworkRepo {
  NetworkRepo._();

  static final Request _request = Request();

  // 获取首页数据流 (推荐)
  static Future<List<FeedItem>> getHomeFeeds({
    int page = 1,
    dynamic firstItem,
    dynamic lastItem,
  }) async {
    try {
      final res = await _request.get(
        ApiConstants.homeFeed,
        queryParameters: {
          'page': page,
          if (firstItem != null) 'firstItem': firstItem,
          if (lastItem != null) 'lastItem': lastItem,
        },
      );
      return _parseFeedList(res.data);
    } catch (e) {
      return [];
    }
  }

  // 获取动态列表 (热榜 / 精选)
  static Future<List<FeedItem>> getDataList({
    required String url,
    int page = 1,
    dynamic firstItem,
    dynamic lastItem,
  }) async {
    try {
      final res = await _request.get(
        ApiConstants.dataList,
        queryParameters: {
          'url': url,
          'page': page,
          if (firstItem != null) 'firstItem': firstItem,
          if (lastItem != null) 'lastItem': lastItem,
        },
      );
      return _parseFeedList(res.data);
    } catch (e) {
      return [];
    }
  }

  // 动态详情
  static Future<FeedItem?> getFeedDetail(dynamic id) async {
    try {
      final res = await _request.get(
        ApiConstants.feedDetail,
        queryParameters: {'id': id},
      );
      if (res.data != null && res.data['data'] != null) {
        return FeedItem.fromJson(Map<String, dynamic>.from(res.data['data']));
      }
    } catch (e) {
      // ignore
    }
    return null;
  }

  // 动态评论列表
  static Future<List<ReplyItem>> getFeedReplies({
    required dynamic id,
    int page = 1,
    dynamic firstItem,
    dynamic lastItem,
  }) async {
    try {
      final res = await _request.get(
        ApiConstants.feedReplyList,
        queryParameters: {
          'id': id,
          'page': page,
          if (firstItem != null) 'firstItem': firstItem,
          if (lastItem != null) 'lastItem': lastItem,
        },
      );
      if (res.data != null && res.data['data'] is List) {
        return (res.data['data'] as List)
            .whereType<Map>()
            .map((e) => ReplyItem.fromJson(Map<String, dynamic>.from(e)))
            .toList();
      }
    } catch (e) {
      // ignore
    }
    return [];
  }

  // 酷图列表
  static Future<List<FeedItem>> getCoolPicList({
    String tag = '',
    int page = 1,
    dynamic firstItem,
    dynamic lastItem,
  }) async {
    try {
      final res = await _request.get(
        ApiConstants.pictureList,
        queryParameters: {
          if (tag.isNotEmpty) 'tag': tag,
          'page': page,
          if (firstItem != null) 'firstItem': firstItem,
          if (lastItem != null) 'lastItem': lastItem,
        },
      );
      return _parseFeedList(res.data);
    } catch (e) {
      return [];
    }
  }

  // 搜索 (type: feed / app / user / topic / dyh)
  static Future<List<FeedItem>> search({
    required String keyword,
    String type = 'feed',
    int page = 1,
  }) async {
    try {
      final res = await _request.get(
        ApiConstants.search,
        queryParameters: {
          'type': type,
          'searchValue': keyword,
          'page': page,
        },
      );
      return _parseFeedList(res.data);
    } catch (e) {
      return [];
    }
  }

  // 应用列表 (应用榜)
  static Future<List<ApkItem>> getAppList({
    int page = 1,
    dynamic firstItem,
    dynamic lastItem,
  }) async {
    try {
      final res = await _request.get(
        ApiConstants.apkHotList,
        queryParameters: {
          'page': page,
          if (firstItem != null) 'firstItem': firstItem,
          if (lastItem != null) 'lastItem': lastItem,
        },
      );
      final data = res.data;
      final rawList = data is Map ? data['data'] : data;
      if (rawList is List) {
        return rawList
            .whereType<Map>()
            .map((e) => ApkItem.fromJson(Map<String, dynamic>.from(e)))
            .toList();
      }
    } catch (e) {
      // ignore
    }
    return [];
  }

  // 应用详情
  static Future<ApkItem?> getApkDetail(dynamic id) async {
    try {
      final res = await _request.get(
        ApiConstants.apkDetail,
        queryParameters: {'id': id},
      );
      if (res.data != null && res.data['data'] is Map) {
        return ApkItem.fromJson(Map<String, dynamic>.from(res.data['data']));
      }
    } catch (e) {
      // ignore
    }
    return null;
  }

  // 问答列表
  static Future<List<FeedItem>> getQuestionList({
    int page = 1,
    dynamic firstItem,
    dynamic lastItem,
  }) async {
    try {
      final res = await _request.get(
        ApiConstants.questionList,
        queryParameters: {
          'page': page,
          if (firstItem != null) 'firstItem': firstItem,
          if (lastItem != null) 'lastItem': lastItem,
        },
      );
      return _parseFeedList(res.data);
    } catch (e) {
      return [];
    }
  }

  // 话题详情
  static Future<Map<String, dynamic>?> getTagDetail(String tag) async {
    try {
      final res = await _request.get(
        ApiConstants.tagDetail,
        queryParameters: {'tag': tag, 'page': 1},
      );
      if (res.data != null && res.data['data'] is Map) {
        return Map<String, dynamic>.from(res.data['data']);
      }
    } catch (e) {
      // ignore
    }
    return null;
  }

  // 用户主页
  static Future<UserProfile?> getUserProfile(dynamic uid) async {
    try {
      final res = await _request.get(
        ApiConstants.userProfile,
        queryParameters: {'uid': uid},
      );
      if (res.data != null && res.data['data'] is Map) {
        return UserProfile.fromJson(Map<String, dynamic>.from(res.data['data']));
      }
    } catch (e) {
      // ignore
    }
    return null;
  }

  // 用户动态
  static Future<List<FeedItem>> getUserFeeds({
    required dynamic uid,
    int page = 1,
    dynamic firstItem,
    dynamic lastItem,
  }) async {
    try {
      final res = await _request.get(
        ApiConstants.userFeedList,
        queryParameters: {
          'uid': uid,
          'page': page,
          if (firstItem != null) 'firstItem': firstItem,
          if (lastItem != null) 'lastItem': lastItem,
        },
      );
      return _parseFeedList(res.data);
    } catch (e) {
      return [];
    }
  }

  static List<FeedItem> _parseFeedList(dynamic data) {
    if (data == null) return [];
    final List<FeedItem> list = [];
    final rawList = data is Map ? data['data'] : data;

    if (rawList is List) {
      for (final item in rawList) {
        if (item is Map) {
          final map = Map<String, dynamic>.from(item);
          // 排除纯结构性空卡片或广告
          final entityType = map['entityType']?.toString();
          if (entityType == 'feed' ||
              entityType == 'picture' ||
              entityType == 'article' ||
              entityType == 'question' ||
              entityType == 'apk' ||
              entityType == 'dyh' ||
              map.containsKey('message') ||
              map.containsKey('message_title') ||
              map.containsKey('title')) {
            list.add(FeedItem.fromJson(map));
          }
        }
      }
    }
    return list;
  }
}