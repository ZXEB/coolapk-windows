import 'package:dio/dio.dart';
import 'api.dart';
import 'request.dart';
import '../models/feed_model.dart';

class NetworkRepo {
  NetworkRepo._();

  static final Request _request = Request();

  // 获取首页数据流 (推荐/头条)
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

  // 获取动态列表 (如热榜、新帖等)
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
        return FeedItem.fromJson(res.data['data']);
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
            .whereType<Map<String, dynamic>>()
            .map((e) => ReplyItem.fromJson(e))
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
          'tag': tag,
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

  // 搜索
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

  static List<FeedItem> _parseFeedList(dynamic data) {
    if (data == null) return [];
    final List<FeedItem> list = [];
    final rawList = data is Map ? data['data'] : data;

    if (rawList is List) {
      for (final item in rawList) {
        if (item is Map<String, dynamic>) {
          // 排除纯结构性空卡片或广告
          final entityType = item['entityType']?.toString();
          if (entityType == 'feed' ||
              entityType == 'picture' ||
              entityType == 'article' ||
              item.containsKey('message') ||
              item.containsKey('title')) {
            list.add(FeedItem.fromJson(item));
          }
        }
      }
    }
    return list;
  }
}
