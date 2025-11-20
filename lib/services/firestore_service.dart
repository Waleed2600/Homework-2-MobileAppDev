import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';
import '../models/message_model.dart';

/// Firestore service for handling database operations
class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ==================== USER OPERATIONS ====================

  /// Get user data by UID
  Future<UserModel?> getUserData(String uid) async {
    try {
      DocumentSnapshot doc = await _firestore.collection('users').doc(uid).get();
      if (doc.exists) {
        return UserModel.fromMap(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      print('Error getting user data: $e');
      return null;
    }
  }

  /// Stream of user data
  Stream<UserModel?> getUserDataStream(String uid) {
    return _firestore
        .collection('users')
        .doc(uid)
        .snapshots()
        .map((snapshot) {
      if (snapshot.exists) {
        return UserModel.fromMap(snapshot.data() as Map<String, dynamic>);
      }
      return null;
    });
  }

  /// Update user profile
  Future<String?> updateUserProfile({
    required String uid,
    String? firstName,
    String? lastName,
    String? role,
    DateTime? dateOfBirth,
  }) async {
    try {
      Map<String, dynamic> updateData = {};
      
      if (firstName != null) updateData['firstName'] = firstName;
      if (lastName != null) updateData['lastName'] = lastName;
      if (role != null) updateData['role'] = role;
      if (dateOfBirth != null) {
        updateData['dateOfBirth'] = Timestamp.fromDate(dateOfBirth);
      }

      await _firestore.collection('users').doc(uid).update(updateData);
      return null; // Success
    } catch (e) {
      return 'Failed to update profile: ${e.toString()}';
    }
  }

  // ==================== MESSAGE OPERATIONS ====================

  /// Send a message to a board
  Future<String?> sendMessage({
    required String boardId,
    required String uid,
    required String username,
    required String message,
  }) async {
    try {
      MessageModel newMessage = MessageModel(
        id: '', // Will be auto-generated
        boardId: boardId,
        uid: uid,
        username: username,
        message: message,
        timestamp: DateTime.now(),
      );

      await _firestore.collection('messages').add(newMessage.toMap());
      return null; // Success
    } catch (e) {
      return 'Failed to send message: ${e.toString()}';
    }
  }

  /// Get messages for a specific board (stream for real-time updates)
  Stream<List<MessageModel>> getMessagesStream(String boardId) {
    return _firestore
        .collection('messages')
        .where('boardId', isEqualTo: boardId)
        .orderBy('timestamp', descending: false)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return MessageModel.fromMap(doc.id, doc.data());
      }).toList();
    });
  }

  /// Get recent messages for a board (one-time fetch)
  Future<List<MessageModel>> getRecentMessages(String boardId, {int limit = 50}) async {
    try {
      QuerySnapshot snapshot = await _firestore
          .collection('messages')
          .where('boardId', isEqualTo: boardId)
          .orderBy('timestamp', descending: true)
          .limit(limit)
          .get();

      return snapshot.docs.map((doc) {
        return MessageModel.fromMap(doc.id, doc.data() as Map<String, dynamic>);
      }).toList().reversed.toList(); // Reverse to show oldest first
    } catch (e) {
      print('Error getting recent messages: $e');
      return [];
    }
  }

  /// Delete a message (optional feature)
  Future<String?> deleteMessage(String messageId) async {
    try {
      await _firestore.collection('messages').doc(messageId).delete();
      return null; // Success
    } catch (e) {
      return 'Failed to delete message: ${e.toString()}';
    }
  }

  /// Get message count for a board
  Future<int> getMessageCount(String boardId) async {
    try {
      AggregateQuerySnapshot snapshot = await _firestore
          .collection('messages')
          .where('boardId', isEqualTo: boardId)
          .count()
          .get();
      
      return snapshot.count ?? 0;
    } catch (e) {
      print('Error getting message count: $e');
      return 0;
    }
  }

  // ==================== UTILITY OPERATIONS ====================

  /// Check if a user document exists
  Future<bool> userExists(String uid) async {
    try {
      DocumentSnapshot doc = await _firestore.collection('users').doc(uid).get();
      return doc.exists;
    } catch (e) {
      print('Error checking if user exists: $e');
      return false;
    }
  }

  /// Get all users (admin feature)
  Future<List<UserModel>> getAllUsers() async {
    try {
      QuerySnapshot snapshot = await _firestore.collection('users').get();
      return snapshot.docs.map((doc) {
        return UserModel.fromMap(doc.data() as Map<String, dynamic>);
      }).toList();
    } catch (e) {
      print('Error getting all users: $e');
      return [];
    }
  }
}
