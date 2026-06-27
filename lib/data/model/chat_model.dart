import 'package:cloud_firestore/cloud_firestore.dart';

class ChatModel {
  final String id;
  final int sender;
  final int to;
  final String text;
  final Timestamp? timestamp;

  const ChatModel({
    required this.id,
    required this.sender,
    required this.to,
    required this.text,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'sender': this.sender,
      'to': this.to,
      'text': this.text,
      'timestamp': this.timestamp ?? Timestamp.now(),
    };
  }

  factory ChatModel.fromMap(String id, Map<String, dynamic> map) {
    return ChatModel(
      id: id,
      sender: map['sender'],
      to: map['to'],
      text: map['text'],
      timestamp: map['timestamp'],
    );
  }
}
