import 'package:flutter_test/flutter_test.dart';
import 'package:coolapk/logic/utils/token_util.dart';
import 'package:coolapk/theme/app_colors.dart';
import 'package:coolapk/logic/models/feed_model.dart';
import 'package:coolapk/logic/models/apk_model.dart';

void main() {
  test('TokenUtils generates valid Coolapk TokenV2', () {
    const device = '1234567890abcdef1234567890abcdef';
    final token = TokenUtils.getTokenV2(device);
    expect(token.startsWith('v2'), true);
    expect(token.length > 20, true);
  });

  test('Coolapk brand colors', () {
    expect(AppColors.primary.value, 0xFF5099FF);
    expect(AppColors.background.value, 0xFFF6F7F9);
    expect(AppColors.surface.value, 0xFFFFFFFF);
    expect(AppColors.accent.value, 0xFFFF9D00);
  });

  test('FeedItem parses reply/source fields', () {
    final item = FeedItem.fromJson({
      'id': 100,
      'fid': 99,
      'entityType': 'feed',
      'message': 'hello',
      'username': 'tester',
      'userAvatar': 'http://a/1.jpg',
      'dateline': '1700000000',
      'likenum': 3,
      'replynum': 2,
      'picArr': ['http://a/2.jpg', 'http://a/3.jpg'],
      'device_title': 'Xiaomi 14 · 小米',
      'dyh_name': '数码好东西',
    });
    expect(item.id, 100);
    expect(item.fid, 99);
    expect(item.picArr.length, 2);
    expect(item.dyhName, '数码好东西');
    expect(item.deviceTitle, '小米');
    expect(item.likenum, 3);
  });

  test('FeedItem.formatDateline returns relative time', () {
    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    expect(FeedItem.formatDateline(now - 30), '刚刚');
    expect(FeedItem.formatDateline(now - 600), '10分钟前');
    expect(FeedItem.formatDateline(now - 7200), '2小时前');
    expect(FeedItem.formatDateline(null), '');
  });

  test('ApkItem parses hotList fields', () {
    final item = ApkItem.fromJson({
      'id': '943586',
      'title': '极简记物',
      'packageName': 'com.looptry.guiwu',
      'apkversionname': '3.2.2',
      'score': '9.5',
      'apksize': '20.1M',
      'ishot': '1',
    });
    expect(item.title, '极简记物');
    expect(item.packageName, 'com.looptry.guiwu');
    expect(item.isHot, true);
    expect(item.score, '9.5');
  });
}