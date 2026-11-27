import 'package:cloud_firestore/cloud_firestore.dart';

class MesssageModel {
  final String id;
  final String senderId;
  final String senderName;
  final String senderRole;
  final String message;
  final String imageUrl;
  final bool isRead;
  final DateTime sentOn;

  MesssageModel({
    required this.id,
    required this.senderId,
    required this.senderName,
    required this.senderRole,
    required this.message,
    this.imageUrl = "",
    this.isRead = false,
    required this.sentOn,
  });

  factory MesssageModel.fromJson(Map<String, dynamic> json) {
    return MesssageModel(
      id: json["id"] ?? "",
      senderId: json["senderId"] ?? "",
      senderName: json["senderName"] ?? "",
      senderRole: json["senderRole"] ?? "Customer",
      message: json["message"] ?? "",
      imageUrl: json["imageUrl"] ?? "",
      isRead: json["isRead"] ?? false,
      // sentOn is null for a moment right after sending with serverTimestamp
      sentOn: (json["sentOn"] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "senderId": senderId,
      "senderName": senderName,
      "senderRole": senderRole,
      "message": message,
      "imageUrl": imageUrl,
      "isRead": isRead,
      "sentOn": Timestamp.fromDate(sentOn),
    };
  }
}
