class ApkItem {
  final dynamic id;
  final String? title;
  final String? shortTitle;
  final String? packageName;
  final String? apkname;
  final String? apkversionname;
  final String? apkversioncode;
  final String? logo;
  final String? score;
  final String? adminScore;
  final String? apksize;
  final int? apklength;
  final String? catName;
  final String? catDir;
  final String? developername;
  final dynamic developeruid;
  final dynamic downnum;
  final String? downCount;
  final dynamic follownum;
  final dynamic favnum;
  final dynamic commentnum;
  final dynamic hotNum;
  final dynamic dateline;
  final String? changeLog;
  final String? description;
  final String? apkUrl;
  final String? entityType;
  final bool isHot;

  ApkItem({
    this.id,
    this.title,
    this.shortTitle,
    this.packageName,
    this.apkname,
    this.apkversionname,
    this.apkversioncode,
    this.logo,
    this.score,
    this.adminScore,
    this.apksize,
    this.apklength,
    this.catName,
    this.catDir,
    this.developername,
    this.developeruid,
    this.downnum,
    this.downCount,
    this.follownum,
    this.favnum,
    this.commentnum,
    this.hotNum,
    this.dateline,
    this.changeLog,
    this.description,
    this.apkUrl,
    this.entityType,
    this.isHot = false,
  });

  factory ApkItem.fromJson(Map<String, dynamic> json) {
    final hot = json['ishot']?.toString() == '1' ||
        json['is_hot']?.toString() == '1' ||
        json['hotlabel']?.toString().isNotEmpty == true;

    return ApkItem(
      id: json['id'] ?? json['entityId'],
      title: json['title']?.toString(),
      shortTitle: json['shorttitle']?.toString(),
      packageName: json['packageName']?.toString() ?? json['apkname']?.toString(),
      apkname: json['apkname']?.toString(),
      apkversionname: json['apkversionname']?.toString() ?? json['version']?.toString(),
      apkversioncode: json['apkversioncode']?.toString(),
      logo: json['logo']?.toString(),
      score: json['score']?.toString() ?? json['adminscore']?.toString(),
      adminScore: json['adminscore']?.toString(),
      apksize: json['apksize']?.toString(),
      apklength: json['apklength'] is num ? (json['apklength'] as num).toInt() : int.tryParse('${json['apklength']}'),
      catName: json['catName']?.toString(),
      catDir: json['catDir']?.toString(),
      developername: json['developername']?.toString(),
      developeruid: json['developeruid'] ?? json['developer_uid'],
      downnum: json['downnum'] ?? 0,
      downCount: json['downCount']?.toString(),
      follownum: json['follownum'] ?? 0,
      favnum: json['favnum'] ?? 0,
      commentnum: json['commentnum'] ?? 0,
      hotNum: json['hot_num'] ?? 0,
      dateline: json['dateline'] ?? json['pubdate'],
      changeLog: json['changelog']?.toString(),
      description: json['description']?.toString(),
      apkUrl: json['apkUrl']?.toString() ?? json['url']?.toString(),
      entityType: json['entityType']?.toString(),
      isHot: hot,
    );
  }
}