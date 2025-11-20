import 'package:flutter/material.dart';

/// Board model representing a message board
/// Can be stored locally or in Firestore
class BoardModel {
  final String boardId;
  final String name;
  final IconData icon;
  final String description;

  BoardModel({
    required this.boardId,
    required this.name,
    required this.icon,
    required this.description,
  });

  /// Convert BoardModel to Map
  Map<String, dynamic> toMap() {
    return {
      'boardId': boardId,
      'name': name,
      'iconCodePoint': icon.codePoint,
      'description': description,
    };
  }

  /// Create BoardModel from Map
  factory BoardModel.fromMap(Map<String, dynamic> map) {
    return BoardModel(
      boardId: map['boardId'] ?? '',
      name: map['name'] ?? '',
      icon: IconData(map['iconCodePoint'] ?? 0xe0b7, fontFamily: 'MaterialIcons'),
      description: map['description'] ?? '',
    );
  }
}

/// Predefined list of message boards
class BoardData {
  static final List<BoardModel> boards = [
    BoardModel(
      boardId: 'general',
      name: 'General',
      icon: Icons.chat_bubble_outline,
      description: 'General discussions and topics',
    ),
    BoardModel(
      boardId: 'announcements',
      name: 'Announcements',
      icon: Icons.campaign,
      description: 'Important announcements and updates',
    ),
    BoardModel(
      boardId: 'tech_support',
      name: 'Tech Support',
      icon: Icons.support_agent,
      description: 'Technical help and support',
    ),
    BoardModel(
      boardId: 'random_chat',
      name: 'Random Chat',
      icon: Icons.forum,
      description: 'Random conversations and fun topics',
    ),
  ];

  /// Get board by ID
  static BoardModel? getBoardById(String boardId) {
    try {
      return boards.firstWhere((board) => board.boardId == boardId);
    } catch (e) {
      return null;
    }
  }
}
