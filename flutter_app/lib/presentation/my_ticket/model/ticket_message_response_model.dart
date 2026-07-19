class TicketMessageResponseModel {
  bool? status;
  String? message;
  MessageData? data;
  dynamic meta;

  TicketMessageResponseModel({this.status, this.message, this.data, this.meta});

  factory TicketMessageResponseModel.fromJson(Map<String, dynamic> json) =>
      TicketMessageResponseModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null ? null : MessageData.fromJson(json["data"]),
        meta: json["meta"],
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data?.toJson(),
    "meta": meta,
  };
}

class MessageData {
  MessageTicket? ticket;
  List<Message>? messages;

  MessageData({this.ticket, this.messages});

  factory MessageData.fromJson(Map<String, dynamic> json) => MessageData(
    ticket: json["ticket"] == null ? null : MessageTicket.fromJson(json["ticket"]),
    messages: json["messages"] == null
        ? []
        : List<Message>.from(json["messages"]!.map((x) => Message.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "ticket": ticket?.toJson(),
    "messages": messages == null
        ? []
        : List<dynamic>.from(messages!.map((x) => x.toJson())),
  };
}

class Message {
  int? id;
  String? message;
  String? avatar;
  String? name;
  String? email;
  bool? isAdmin;
  List<String>? attachments;
  String? createdAt;
  Message? parent;

  Message({
    this.id,
    this.message,
    this.avatar,
    this.name,
    this.email,
    this.isAdmin,
    this.attachments,
    this.createdAt,
    this.parent,
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
    id: json["id"],
    message: json["message"],
    avatar: json["avatar"],
    name: json["name"],
    email: json["email"],
    isAdmin: json["is_admin"],
    attachments: json["attachments"] == null
        ? []
        : List<String>.from(json["attachments"]!.map((x) => x)),
    createdAt: json["created_at"],
    parent: json["parent"] == null ? null : Message.fromJson(json["parent"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "message": message,
    "avatar": avatar,
    "name": name,
    "email": email,
    "is_admin": isAdmin,
    "attachments": attachments == null
        ? []
        : List<dynamic>.from(attachments!.map((x) => x)),
    "created_at": createdAt,
    "parent": parent?.toJson(),
  };
}

class MessageTicket {
  int? id;
  String? uuid;
  User? user;
  String? title;
  String? message;
  String? priority;
  String? status;
  String? lastReply;
  List<dynamic>? attachments;
  String? createdAt;

  MessageTicket({
    this.id,
    this.uuid,
    this.user,
    this.title,
    this.message,
    this.priority,
    this.status,
    this.lastReply,
    this.attachments,
    this.createdAt,
  });

  factory MessageTicket.fromJson(Map<String, dynamic> json) => MessageTicket(
    id: json["id"],
    uuid: json["uuid"],
    user: json["user"] == null ? null : User.fromJson(json["user"]),
    title: json["title"],
    message: json["message"],
    priority: json["priority"],
    status: json["status"],
    lastReply: json["last_reply"],
    attachments: json["attachments"] == null
        ? []
        : List<dynamic>.from(json["attachments"]!.map((x) => x)),
    createdAt: json["created_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "uuid": uuid,
    "user": user?.toJson(),
    "title": title,
    "message": message,
    "priority": priority,
    "status": status,
    "last_reply": lastReply,
    "attachments": attachments == null
        ? []
        : List<dynamic>.from(attachments!.map((x) => x)),
    "created_at": createdAt,
  };
}

class User {
  String? name;
  String? email;

  User({this.name, this.email});

  factory User.fromJson(Map<String, dynamic> json) =>
      User(name: json["name"], email: json["email"]);

  Map<String, dynamic> toJson() => {"name": name, "email": email};
}
