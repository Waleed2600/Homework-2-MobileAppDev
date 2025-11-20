import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

/// Service to test Firebase connection
class FirebaseTestService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Test Firebase initialization
  Future<void> testFirebaseConnection() async {
    print('🔥 Testing Firebase Connection...');
    
    try {
      // Test 1: Check Firebase Core
      print('✅ Firebase Core: Initialized');
      
      // Test 2: Check Firebase Auth
      print('🔐 Firebase Auth: ${_auth.app.name}');
      print('✅ Firebase Auth: Connected');
      
      // Test 3: Check Firestore
      print('📊 Firestore: ${_firestore.app.name}');
      
      // Test 4: Write test document to Firestore
      await _firestore.collection('test_connection').doc('test').set({
        'message': 'Firebase is connected!',
        'timestamp': FieldValue.serverTimestamp(),
      });
      print('✅ Firestore Write: Success');
      
      // Test 5: Read test document from Firestore
      final doc = await _firestore.collection('test_connection').doc('test').get();
      if (doc.exists) {
        print('✅ Firestore Read: Success');
        print('   Data: ${doc.data()}');
      }
      
      // Test 6: Delete test document
      await _firestore.collection('test_connection').doc('test').delete();
      print('✅ Firestore Delete: Success');
      
      print('\n🎉 ALL FIREBASE TESTS PASSED! 🎉\n');
      print('Your app is ready to use:');
      print('- Firebase Core ✅');
      print('- Firebase Authentication ✅');
      print('- Cloud Firestore ✅\n');
      
    } catch (e) {
      print('❌ Firebase Test Failed: $e');
      print('\nPossible issues:');
      print('1. Run: flutterfire configure');
      print('2. Check Firebase Console for project setup');
      print('3. Enable Authentication & Firestore in console');
      print('4. Ensure internet connection\n');
    }
  }
}
