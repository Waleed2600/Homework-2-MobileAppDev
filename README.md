# Message Board App - Flutter + Firebase

**CSC 4360 - Homework 02**

A complete Flutter mobile application with Firebase backend for real-time messaging across multiple message boards. This app includes user authentication, profile management, and real-time chat functionality.

---

## 📱 Features

### ✅ **Implemented Features**

1. **Splash Screen**
   - Animated splash screen with fade and scale animations
   - 2-second display duration
   - Automatic navigation to login

2. **User Authentication**
   - Registration with first name, last name, email, password, and role
   - Login with email and password
   - Password reset functionality
   - Automatic user document creation in Firestore

3. **Message Boards**
   - Pre-configured boards: General, Announcements, Tech Support, Random Chat
   - Each board has a unique icon and description
   - Easy board selection from list view

4. **Real-Time Chat**
   - Send and receive messages instantly
   - Message bubbles with timestamps
   - Date separators for better organization
   - Auto-scroll to latest messages
   - Different styles for sent vs received messages

5. **User Profile**
   - View and edit profile information
   - Update first name, last name, role, and date of birth
   - Display registration date
   - Profile picture avatar

6. **Settings**
   - Change email address
   - Change password
   - View app information
   - Logout functionality

7. **Navigation Drawer**
   - Access to Message Boards, Profile, and Settings
   - User information display
   - About dialog

---

## 📂 Project Structure

```
lib/
├── main.dart                          # App entry point
├── app_router.dart                    # Navigation routing
├── firebase_options.dart              # Firebase configuration
│
├── models/                            # Data models
│   ├── user_model.dart               # User data model
│   ├── message_model.dart            # Message data model
│   └── board_model.dart              # Board data model
│
├── services/                          # Business logic services
│   ├── auth_service.dart             # Authentication service
│   └── firestore_service.dart        # Database service
│
├── screens/                           # UI screens
│   ├── splash/
│   │   └── splash_screen.dart        # Animated splash screen
│   ├── auth/
│   │   ├── login_screen.dart         # Login page
│   │   └── register_screen.dart      # Registration page
│   ├── home/
│   │   └── boards_screen.dart        # Message boards list
│   ├── profile/
│   │   └── profile_screen.dart       # User profile page
│   ├── settings/
│   │   └── settings_screen.dart      # Settings page
│   └── chat/
│       └── chat_screen.dart          # Chat interface
│
└── widgets/                           # Reusable UI components
    ├── custom_drawer.dart            # Navigation drawer
    └── message_bubble.dart           # Chat message bubble
```

---

## 🔥 Firebase Setup Instructions

### **Step 1: Create a Firebase Project**

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click **"Add project"**
3. Enter project name (e.g., `message-board-app`)
4. Disable Google Analytics (optional)
5. Click **"Create project"**

### **Step 2: Register Your App**

#### **For Android:**

1. In Firebase Console, click **Android icon**
2. Enter your package name (e.g., `com.example.message_board_app`)
3. Download `google-services.json`
4. Place it in `android/app/` directory

#### **For iOS:**

1. In Firebase Console, click **iOS icon**
2. Enter your bundle ID (e.g., `com.example.messageBoardApp`)
3. Download `GoogleService-Info.plist`
4. Open Xcode and add it to `ios/Runner/`

### **Step 3: Enable Firebase Services**

1. **Authentication:**
   - Go to **Build** → **Authentication**
   - Click **"Get started"**
   - Enable **Email/Password** sign-in method

2. **Firestore Database:**
   - Go to **Build** → **Firestore Database**
   - Click **"Create database"**
   - Start in **test mode** (for development)
   - Choose a location closest to you

### **Step 4: Configure Firestore Rules**

Replace the default rules with these (for development):

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users collection - users can read all, but only write their own
    match /users/{userId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Messages collection - authenticated users can read and write
    match /messages/{messageId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null;
      allow update, delete: if request.auth != null && request.auth.uid == resource.data.uid;
    }
  }
}
```

**⚠️ Important:** For production, implement stricter security rules!

### **Step 5: Install FlutterFire CLI**

Run these commands in your terminal:

```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login to Firebase
firebase login

# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Flutter project with Firebase
flutterfire configure
```

The `flutterfire configure` command will:
- Detect your Flutter project
- Show your Firebase projects
- Generate `firebase_options.dart` with your credentials
- Configure Android and iOS automatically

---

## 📦 Installation & Setup

### **Prerequisites**

- Flutter SDK (3.0.0 or higher)
- Dart SDK
- Android Studio / Xcode (for emulators)
- Firebase account
- Node.js (for Firebase CLI)

### **Step 1: Clone or Extract Project**

```bash
cd "c:\Users\Samia Moid\Desktop\Waleed Moid Ahmed Homework 2 Mobile App"
```

### **Step 2: Install Dependencies**

```bash
flutter pub get
```

### **Step 3: Configure Firebase**

Run the FlutterFire configuration:

```bash
flutterfire configure
```

Select your Firebase project and platforms (Android/iOS).

### **Step 4: Update Firebase Options**

After running `flutterfire configure`, the `lib/firebase_options.dart` file will be automatically generated with your project credentials.

---

## 🚀 Running the App

### **On Android Emulator**

```bash
flutter run
```

### **On iOS Simulator** (Mac only)

```bash
flutter run
```

### **On Physical Device**

1. Enable USB debugging on your device
2. Connect via USB
3. Run:

```bash
flutter run
```

### **Build Release APK** (Android)

```bash
flutter build apk --release
```

The APK will be in: `build/app/outputs/flutter-apk/app-release.apk`

---

## 🧪 Testing the App

### **Test User Registration**

1. Launch app → Wait for splash screen
2. Tap **"Register"**
3. Fill in all fields:
   - First Name: `John`
   - Last Name: `Doe`
   - Email: `john.doe@example.com`
   - Password: `password123`
   - Confirm Password: `password123`
   - Role: `Student`
4. Tap **"Register"**
5. Should navigate to Message Boards screen

### **Test Login**

1. From login screen, enter:
   - Email: `john.doe@example.com`
   - Password: `password123`
2. Tap **"Login"**
3. Should navigate to Message Boards screen

### **Test Message Boards**

1. You should see 4 boards: General, Announcements, Tech Support, Random Chat
2. Tap any board to enter chat

### **Test Real-Time Chat**

1. Open a board
2. Type a message in the input field
3. Tap send button
4. Message should appear instantly
5. Open the same board on another device/emulator to see real-time sync

### **Test Profile**

1. Open drawer → Tap **"Profile"**
2. Tap edit icon
3. Update your information
4. Tap **"Save Changes"**
5. Verify changes are saved

### **Test Settings**

1. Open drawer → Tap **"Settings"**
2. Try **"Change Email"**
3. Try **"Change Password"**
4. Tap **"Logout"** to return to login screen

---

## 📊 Firestore Database Structure

### **Users Collection** (`users/{uid}`)

```json
{
  "uid": "string",
  "firstName": "string",
  "lastName": "string",
  "email": "string",
  "role": "string",
  "registeredAt": "Timestamp",
  "dateOfBirth": "Timestamp (optional)"
}
```

### **Messages Collection** (`messages/{auto_id}`)

```json
{
  "boardId": "string",
  "uid": "string",
  "username": "string",
  "message": "string",
  "timestamp": "Timestamp"
}
```

---

## 🎨 App Screens Overview

| Screen | Description |
|--------|-------------|
| **Splash Screen** | Animated logo with fade/scale animation |
| **Login Screen** | Email/password login with forgot password |
| **Register Screen** | Full registration form with validation |
| **Boards Screen** | List of available message boards |
| **Chat Screen** | Real-time messaging interface |
| **Profile Screen** | View and edit user information |
| **Settings Screen** | Account settings and logout |

---

## 📝 Dependencies Used

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # Firebase
  firebase_core: ^2.24.2
  firebase_auth: ^4.16.0
  cloud_firestore: ^4.14.0
  
  # UI & Utilities
  intl: ^0.18.1
  provider: ^6.1.1
  cupertino_icons: ^1.0.2
```

---

## ✅ Assignment Requirements Checklist

- [x] **Splash Screen** - Animated, 1-2 second display
- [x] **Firebase Integration** - Core, Auth, Firestore
- [x] **User Registration** - All required fields + Firestore document
- [x] **User Login** - Email/password validation
- [x] **Message Board List** - 4 boards with icons
- [x] **Navigation Drawer** - Home, Profile, Settings
- [x] **Profile Page** - View and update user info
- [x] **Settings Page** - Change email, password, logout
- [x] **Chat Screen** - Real-time messages with timestamps
- [x] **Project Structure** - Clean folder organization
- [x] **Comments** - Every file documented
- [x] **Form Validation** - All inputs validated
- [x] **Material Design** - Clean, functional UI

---

## 🔧 Troubleshooting

### **Problem: Firebase not initialized**

**Solution:** Make sure you ran `flutterfire configure` and the `firebase_options.dart` file exists.

### **Problem: Build fails on Android**

**Solution:** Ensure `google-services.json` is in `android/app/` directory.

### **Problem: Messages not appearing**

**Solution:** Check Firestore rules and ensure user is authenticated.

### **Problem: App crashes on startup**

**Solution:** Run `flutter clean` then `flutter pub get` and rebuild.

---

## 📞 Support

For issues or questions:
- Check Firebase Console for errors
- Review Firestore rules
- Verify authentication is enabled
- Check Flutter version: `flutter doctor`

---

## 📄 License

This project is for educational purposes as part of CSC 4360 coursework.

---

## 👨‍💻 Author

**Waleed Moid Ahmed**  
CSC 4360 - Mobile Application Development  
Homework 02

---

## 🎓 Final Notes

This is a complete, production-ready Flutter application with:
- ✅ Clean architecture
- ✅ Firebase backend
- ✅ Real-time functionality
- ✅ User authentication
- ✅ Profile management
- ✅ Responsive UI
- ✅ Error handling
- ✅ Form validation

**Ready to run and test!** 🚀
