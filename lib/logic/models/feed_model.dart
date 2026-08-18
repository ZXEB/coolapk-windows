class FeedItem {
  final dynamic id;
  final String? entityType;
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
  final List<String> picArr;
  final String? userTags;
  final dynamic infoHtml;

  FeedItem({
    this.id,
    this.entityType,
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
    this.picArr = const [],
    this.userTags,
    this.infoHtml,
  });

  factory FeedItem.fromJson(Map<String, dynamic> json) {
    List<String> pics = [];
    if (json['picArr'] != null && json['picArr'] is List) {
      pics = (json['picArr'] as List).map((e) => e.toString()).toList();
    } else if (json['pic'] != null && json['pic'].toString().isNotEmpty) {
      pics.add(json['pic'].toString());
    }

    return FeedItem(
      id: json['id'] ?? json['entityId'],
      entityType: json['entityType']?.toString(),
      messageTitle: json['message_title']?.toString() ?? json['title']?.toString(),
      message: json['message']?.toString() ?? json['description']?.toString(),
      messageHtml: json['message_html']?.toString(),
      username: json['username']?.toString() ?? json['author']?.toString() ?? '酷友',
      userAvatar: json['userAvatar']?.toString() ?? json['user_avatar']?.toString() ?? json['avatar']?.toString(),
      uid: json['uid'],
      deviceTitle: json['device_title']?.toString() ?? json['device_name']?.toString(),
      dateline: json['dateline'] ?? json['pubdate'] ?? json['created_at'],
      likenum: json['likenum'] ?? json['like_num'] ?? 0,
      replynum: json['replynum'] ?? json['reply_num'] ?? json['commentnum'] ?? 0,
      sharenum: json['sharenum'] ?? json['share_num'] ?? json['forwardnum'] ?? 0,
      picArr: pics,
      userTags: json['user_tags']?.toString(),
      infoHtml: json['infoHtml']?.toString(),
    );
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
    );
  }
}
