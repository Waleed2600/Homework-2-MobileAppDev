import 'package:cloud_firestore/cloud_firestore.dart';

/// User model representing a user in the message board app
/// Stored in Firestore under users/{uid}
class UserModel {
  final String uid;
  final String firstName;
  final String lastName;
  final String email;
  final String role; // student, instructor, admin
  final DateTime registeredAt;
  final DateTime? dateOfBirth;

  UserModel({
    required this.uid,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.role,
    required this.registeredAt,
    this.dateOfBirth,
  });

  /// Get full name
  String get fullName => '$firstName $lastName';

  /// Convert UserModel to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'role': role,
      'registeredAt': Timestamp.fromDate(registeredAt),
      'dateOfBirth': dateOfBirth != null ? Timestamp.fromDate(dateOfBirth!) : null,
    };
  }

  /// Create UserModel from Firestore document
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      firstName: map['firstName'] ?? '',
      lastName: map['lastName'] ?? '',
      email: map['email'] ?? '',
      role: map['role'] ?? 'student',
      registeredAt: (map['registeredAt'] as Timestamp).toDate(),
      dateOfBirth: map['dateOfBirth'] != null 
          ? (map['dateOfBirth'] as Timestamp).toDate() 
          : null,
    );
  }

  /// Create a copy of UserModel with updated fields
  UserModel copyWith({
    String? uid,
    String? firstName,
    String? lastName,
    String? email,
    String? role,
    DateTime? registeredAt,
    DateTime? dateOfBirth,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      role: role ?? this.role,
      registeredAt: registeredAt ?? this.registeredAt,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
    );
  }
}
