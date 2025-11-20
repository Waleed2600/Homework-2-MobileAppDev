import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

/// Service for verifying Firebase connectivity and health
class FirebaseHealthCheck {
  /// Tests Firebase Core initialization
  static Future<bool> testFirebaseCore() async {
    try {
      final app = Firebase.app();
      print('✅ Firebase Core: Connected (${app.name})');
      return true;
    } catch (e) {
      print('❌ Firebase Core: Error - $e');
      return false;
    }
  }

  /// Tests Firebase Authentication connection
  static Future<bool> testFirebaseAuth() async {
    try {
      final auth = FirebaseAuth.instance;
      print('✅ Firebase Auth: Connected (${auth.app.name})');
      return true;
    } catch (e) {
      print('❌ Firebase Auth: Error - $e');
      return false;
    }
  }

  /// Tests Firestore write capability
  static Future<bool> testFirestoreWrite() async {
    try {
      await FirebaseFirestore.instance.collection('test_connection').add({
        'timestamp': DateTime.now().toIso8601String(),
        'message': 'Firebase connection OK',
      });
      print('✅ Firestore Write: Success');
      return true;
    } catch (e) {
      print('❌ Firestore Write: Error - $e');
      return false;
    }
  }

  /// Runs all health checks
  static Future<void> runAllChecks() async {
    print('\n🔥 Running Firebase Health Checks...\n');
    
    final coreOk = await testFirebaseCore();
    final authOk = await testFirebaseAuth();
    final firestoreOk = await testFirestoreWrite();
    
    if (coreOk && authOk && firestoreOk) {
      print('\n🎉 All Firebase services are operational! 🎉\n');
    } else {
      print('\n⚠️  Some Firebase services encountered issues.\n');
    }
  }
}
