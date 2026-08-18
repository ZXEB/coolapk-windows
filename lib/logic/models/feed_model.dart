class FeedItem {
  final dynamic id;
  final dynamic fid;
  final String? entityType;
  final int? feedType;
  final String? feedTypeName;
  final String? messageTitle;
  final String? message;
  final String? messageHtml;
  final String? username;
  final String? userAvatar;
  final dynamic uid;
  final String? deviceTitle;
  final dynamic dateline;
  final dynamic likenum;
  final dynamic replynum;
  final dynamic sharenum;
  final dynamic favnum;
  final List<String> picArr;
  final String? userTags;
  final dynamic infoHtml;
  final String? title;
  final String? dyhName;
  final dynamic sourceId;
  final String? shareUrl;
  final String? ttitle;
  final String? ttpic;
  final String? tgurl;
  final String? tsubtitle;
  final String? extraTitle;
  final String? extraPic;
  final String? extraUrl;
  final List<String> tags;

  FeedItem({
    this.id,
    this.fid,
    this.entityType,
    this.feedType,
    this.feedTypeName,
    this.messageTitle,
    this.message,
    this.messageHtml,
    this.username,
    this.userAvatar,
    this.uid,
    this.deviceTitle,
    this.dateline,
    this.likenum,
    this.replynum,
    this.sharenum,
    this.favnum,
    this.picArr = const [],
    this.userTags,
    this.infoHtml,
    this.title,
    this.dyhName,
    this.sourceId,
    this.shareUrl,
    this.ttitle,
    this.ttpic,
    this.tgurl,
    this.tsubtitle,
    this.extraTitle,
    this.extraPic,
    this.extraUrl,
    this.tags = const [],
  });

  factory FeedItem.fromJson(Map<String, dynamic> json) {
    List<String> pics = [];
    if (json['picArr'] != null && json['picArr'] is List) {
      pics = (json['picArr'] as List).map((e) => e.toString()).toList();
    } else if (json['pic'] != null && json['pic'].toString().isNotEmpty) {
      pics.add(json['pic'].toString());
    }

    List<String> tagList = [];
    if (json['tags'] is List) {
      tagList = (json['tags'] as List)
          .map((e) => e is Map ? (e['title'] ?? '').toString() : e.toString())
          .where((e) => e.isNotEmpty)
          .toList();
    }

    final device = json['device_title']?.toString() ?? json['device_name']?.toString() ?? '';
    final deviceTitle = device.contains('·') ? device.split('·').last.trim() : device;

    return FeedItem(
      id: json['id'] ?? json['entityId'],
      fid: json['fid'] ?? json['id'],
      entityType: json['entityType']?.toString(),
      feedType: json['feedType'] is num ? (json['feedType'] as num).toInt() : null,
      feedTypeName: json['feedTypeName']?.toString(),
      messageTitle: json['message_title']?.toString() ?? json['title']?.toString(),
      message: json['message']?.toString() ?? json['description']?.toString(),
      messageHtml: json['message_html']?.toString(),
      username: json['username']?.toString() ?? json['author']?.toString() ?? '酷友',
      userAvatar: json['userAvatar']?.toString() ?? json['user_avatar']?.toString() ?? json['avatar']?.toString(),
      uid: json['uid'],
      deviceTitle: deviceTitle,
      dateline: json['dateline'] ?? json['pubdate'] ?? json['created_at'],
      likenum: json['likenum'] ?? json['like_num'] ?? 0,
      replynum: json['replynum'] ?? json['reply_num'] ?? json['commentnum'] ?? 0,
      sharenum: json['sharenum'] ?? json['share_num'] ?? json['forwardnum'] ?? 0,
      favnum: json['favnum'] ?? 0,
      picArr: pics,
      userTags: json['user_tags']?.toString(),
      infoHtml: json['infoHtml']?.toString(),
      title: json['title']?.toString(),
      dyhName: json['dyh_name']?.toString(),
      sourceId: json['source_id'],
      shareUrl: json['shareUrl']?.toString(),
      ttitle: json['ttitle']?.toString(),
      ttpic: json['ttpic']?.toString() ?? json['tpic']?.toString(),
      tgurl: json['turl']?.toString(),
      tsubtitle: json['tsubtitle']?.toString(),
      extraTitle: json['extra_title']?.toString(),
      extraPic: json['extra_pic']?.toString(),
      extraUrl: json['extra_url']?.toString(),
      tags: tagList,
    );
  }

  static String formatDateline(dynamic dateline) {
    if (dateline == null) return '';
    try {
      int ts;
      if (dateline is int) {
        ts = dateline;
      } else if (dateline is String) {
        ts = int.tryParse(dateline) ?? 0;
      } else {
        return dateline.toString();
      }
      if (ts == 0) return dateline.toString();

      final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      final diff = now - ts;
      if (diff < 60) return '刚刚';
      if (diff < 3600) return '${diff ~/ 60}分钟前';
      if (diff < 86400) return '${diff ~/ 3600}小时前';
      if (diff < 86400 * 30) return '${diff ~/ 86400}天前';
      if (diff < 86400 * 365) return '${diff ~/ (86400 * 30)}个月前';

      final d = DateTime.fromMillisecondsSinceEpoch(ts * 1000);
      return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
    } catch (_) {
      return '';
    }
  }
}

class ReplyItem {
  final dynamic id;
  final String? message;
  final String? username;
  final String? userAvatar;
  final dynamic uid;
  final dynamic dateline;
  final dynamic likenum;
  final dynamic replynum;
  final List<ReplyItem> replyRows;
  final String? rusername;
  final String? pic;
  final String? deviceTitle;

  ReplyItem({
    this.id,
    this.message,
    this.username,
    this.userAvatar,
    this.uid,
    this.dateline,
    this.likenum,
    this.replynum,
    this.replyRows = const [],
    this.rusername,
    this.pic,
    this.deviceTitle,
  });

  factory ReplyItem.fromJson(Map<String, dynamic> json) {
    List<ReplyItem> subReplies = [];
    if (json['replyRows'] != null && json['replyRows'] is List) {
      subReplies = (json['replyRows'] as List)
          .whereType<Map<String, dynamic>>()
          .map((e) => ReplyItem.fromJson(e))
          .toList();
    }

    return ReplyItem(
      id: json['id'],
      message: json['message']?.toString(),
      username: json['username']?.toString() ?? '酷友',
      userAvatar: json['userAvatar']?.toString(),
      uid: json['uid'],
      dateline: json['dateline'],
      likenum: json['likenum'] ?? 0,
      replynum: json['replynum'] ?? 0,
      replyRows: subReplies,
      rusername: json['rusername']?.toString(),
      pic: json['pic']?.toString(),
      deviceTitle: json['device_title']?.toString(),
    );
  }
}

class UserProfile {
  final dynamic uid;
  final String? username;
  final dynamic level;
  final dynamic experience;
  final String? avatar;
  final String? cover;
  final String? bio;
  final dynamic tfeed;
  final dynamic tfollow;
  final dynamic tfans;
  final dynamic tqlist;
  final dynamic tfav;
  final String? gender;
  final dynamic coolday;
  final String? verifyLabel;

  UserProfile({
    this.uid,
    this.username,
    this.level,
    this.experience,
    this.avatar,
    this.cover,
    this.bio,
    this.tfeed,
    this.tfollow,
    this.tfans,
    this.tqlist,
    this.tfav,
    this.gender,
    this.coolday,
    this.verifyLabel,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      uid: json['uid'],
      username: json['username']?.toString(),
      level: json['level'],
      experience: json['experience'],
      avatar: json['temp_avatar']?.toString() ?? json['avatar']?.toString(),
      cover: json['temp_avatar_cover']?.toString() ?? json['avatar_cover']?.toString(),
      bio: json['bio']?.toString(),
      tfeed: json['tfeed'] ?? json['feed'] ?? 0,
      tfollow: json['tfollow'] ?? json['follow'] ?? 0,
      tfans: json['tfans'] ?? json['fans'] ?? 0,
      tqlist: json['tqlist'] ?? 0,
      tfav: json['tfav'] ?? 0,
      gender: json['gender']?.toString(),
      coolday: json['coolday'],
      verifyLabel: json['verify_label']?.toString() ?? json['verifyInfo']?.toString(),
    );
  }
}