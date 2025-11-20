import 'package:cloud_firestore/cloud_firestore.dart';

/// Message model representing a chat message in a board
/// Stored in Firestore under messages/{auto_id}
class MessageModel {
  final String id;
  final String boardId;
  final String uid;
  final String username;
  final String message;
  final DateTime timestamp;

  MessageModel({
    required this.id,
    required this.boardId,
    required this.uid,
    required this.username,
    required this.message,
    required this.timestamp,
  });

  /// Convert MessageModel to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'boardId': boardId,
      'uid': uid,
      'username': username,
      'message': message,
      'timestamp': Timestamp.fromDate(timestamp),
    };
  }

  /// Create MessageModel from Firestore document
  factory MessageModel.fromMap(String id, Map<String, dynamic> map) {
    return MessageModel(
      id: id,
      boardId: map['boardId'] ?? '',
      uid: map['uid'] ?? '',
      username: map['username'] ?? 'Unknown',
      message: map['message'] ?? '',
      timestamp: (map['timestamp'] as Timestamp).toDate(),
    );
  }

  /// Format timestamp for display (e.g., "10:30 AM")
  String getFormattedTime() {
    final hour = timestamp.hour > 12 ? timestamp.hour - 12 : timestamp.hour;
    final minute = timestamp.minute.toString().padLeft(2, '0');
    final period = timestamp.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }

  /// Format date and time for display (e.g., "Nov 19, 2025 at 10:30 AM")
  String getFormattedDateTime() {
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    final month = months[timestamp.month - 1];
    final day = timestamp.day;
    final year = timestamp.year;
    return '$month $day, $year at ${getFormattedTime()}';
  }
}
