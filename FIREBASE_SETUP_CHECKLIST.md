# Firebase Setup Checklist

## ☑️ Pre-Setup
- [ ] Flutter SDK installed (`flutter doctor`)
- [ ] Firebase account created
- [ ] Node.js installed (for Firebase CLI)

---

## ☑️ Firebase Console Setup

### 1. Create Firebase Project
- [ ] Go to https://console.firebase.google.com/
- [ ] Click "Add project"
- [ ] Enter project name
- [ ] Disable Google Analytics (optional)
- [ ] Click "Create project"

### 2. Register Your App

**For Android:**
- [ ] Click Android icon
- [ ] Package name: `com.example.message_board_app`
- [ ] Download `google-services.json`
- [ ] Place in `android/app/`

**For iOS:**
- [ ] Click iOS icon
- [ ] Bundle ID: `com.example.messageBoardApp`
- [ ] Download `GoogleService-Info.plist`
- [ ] Add to Xcode project in `ios/Runner/`

### 3. Enable Authentication
- [ ] Go to Build → Authentication
- [ ] Click "Get started"
- [ ] Enable "Email/Password" sign-in method
- [ ] Save

### 4. Create Firestore Database
- [ ] Go to Build → Firestore Database
- [ ] Click "Create database"
- [ ] Select "Start in test mode"
- [ ] Choose location (closest to you)
- [ ] Click "Enable"

### 5. Configure Firestore Rules
- [ ] Go to Firestore Database → Rules tab
- [ ] Copy rules from `firestore.rules` file
- [ ] Click "Publish"

---

## ☑️ Local Project Setup

### 1. Install Firebase Tools
```bash
# Install Firebase CLI
npm install -g firebase-tools

# Verify installation
firebase --version
```

### 2. Login to Firebase
```bash
firebase login
```

### 3. Install FlutterFire CLI
```bash
dart pub global activate flutterfire_cli

# Verify installation
flutterfire --version
```

### 4. Configure Flutter Project
```bash
# Run in project root
flutterfire configure
```

This will:
- [ ] Detect your Flutter project
- [ ] Show your Firebase projects
- [ ] Select project
- [ ] Select platforms (Android/iOS)
- [ ] Generate `firebase_options.dart`
- [ ] Update Android/iOS configuration

### 5. Install Dependencies
```bash
flutter pub get
```

---

## ☑️ Verification Steps

### 1. Check Files Exist
- [ ] `lib/firebase_options.dart` exists
- [ ] `android/app/google-services.json` exists (Android)
- [ ] `ios/Runner/GoogleService-Info.plist` exists (iOS)

### 2. Test Firebase Connection
```bash
flutter run
```

- [ ] App launches without errors
- [ ] Registration creates user in Firebase Console
- [ ] Login works
- [ ] Messages appear in Firestore

### 3. Verify in Firebase Console

**Authentication:**
- [ ] Go to Authentication → Users
- [ ] Test user should appear after registration

**Firestore:**
- [ ] Go to Firestore Database → Data
- [ ] `users` collection should exist
- [ ] `messages` collection should exist after sending a message

---

## ☑️ Production Checklist (Before Publishing)

- [ ] Update Firestore security rules for production
- [ ] Enable App Check for security
- [ ] Set up Firebase Analytics
- [ ] Configure proper error logging
- [ ] Test on physical devices
- [ ] Update package name/bundle ID for production
- [ ] Generate signing keys for release builds
- [ ] Test all authentication flows
- [ ] Test all CRUD operations
- [ ] Performance testing
- [ ] Security audit

---

## 📊 Expected Firebase Structure

### Authentication Users
After registration, you should see users in Authentication tab with:
- Email
- User UID
- Creation date
- Last sign-in

### Firestore Collections

**users/{uid}:**
```
{
  uid: "abc123...",
  firstName: "John",
  lastName: "Doe",
  email: "john@example.com",
  role: "student",
  registeredAt: Timestamp,
  dateOfBirth: Timestamp (optional)
}
```

**messages/{messageId}:**
```
{
  boardId: "general",
  uid: "abc123...",
  username: "John Doe",
  message: "Hello world!",
  timestamp: Timestamp
}
```

---

## ✅ Setup Complete!

If all checkboxes are checked, your Firebase setup is complete and you're ready to run the app!

---

## 🆘 Troubleshooting

**Issue:** `flutterfire` command not found
- **Fix:** Add Dart pub global bin to PATH
- Windows: Add `%USERPROFILE%\AppData\Local\Pub\Cache\bin`
- Mac/Linux: Add `$HOME/.pub-cache/bin`

**Issue:** Firebase initialization error
- **Fix:** Delete and regenerate `firebase_options.dart` by running `flutterfire configure` again

**Issue:** Google services plugin error
- **Fix:** Ensure `google-services.json` is in correct location and rebuild

**Issue:** Pod install fails (iOS)
- **Fix:** `cd ios && pod install --repo-update`

---

**Need more help? Check README.md for detailed instructions!**
