class NotificationResponseModel {
  bool? status;
  String? message;
  List<Notifications>? data;
  Meta? meta;

  NotificationResponseModel({this.status, this.message, this.data, this.meta});

  factory NotificationResponseModel.fromJson(Map<String, dynamic> json) =>
      NotificationResponseModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<Notifications>.from(
                json["data"]!.map((x) => Notifications.fromJson(x)),
              ),
        meta: json["meta"] == null ? null : Meta.fromJson(json["meta"]),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
    "meta": meta?.toJson(),
  };
}

class Notifications {
  int? id;
  String? title;
  String? message;
  bool? isRead;
  String? type;
  String? createdAt;

  Notifications({
    this.id,
    this.title,
    this.message,
    this.isRead,
    this.type,
    this.createdAt,
  });

  factory Notifications.fromJson(Map<String, dynamic> json) => Notifications(
    id: json["id"],
    title: json["title"],
    message: json["message"],
    isRead: json["is_read"],
    type: json["type"],
    createdAt: json["created_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "message": message,
    "is_read": isRead,
    "type": type,
    "created_at": createdAt,
  };
}

class Meta {
  int? currentPage;
  int? lastPage;
  int? perPage;
  int? total;
  int? unreadCount;

  Meta({
    this.currentPage,
    this.lastPage,
    this.perPage,
    this.total,
    this.unreadCount,
  });

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
    currentPage: json["current_page"],
    lastPage: json["last_page"],
    perPage: json["per_page"],
    total: json["total"],
    unreadCount: json["unread_count"],
  );

  Map<String, dynamic> toJson() => {
    "current_page": currentPage,
    "last_page": lastPage,
    "per_page": perPage,
    "total": total,
    "unread_count": unreadCount,
  };
}
