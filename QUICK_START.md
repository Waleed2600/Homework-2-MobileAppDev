# Quick Start Guide

## 🚀 Get Started in 5 Minutes

### Step 1: Install Dependencies
```bash
flutter pub get
```

### Step 2: Setup Firebase

**Option A - Automatic (Recommended):**
```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login
firebase login

# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure your project
flutterfire configure
```

**Option B - Manual:**
1. Create a Firebase project at https://console.firebase.google.com/
2. Enable Email/Password authentication
3. Create a Firestore database
4. Download config files:
   - `google-services.json` for Android → place in `android/app/`
   - `GoogleService-Info.plist` for iOS → place in `ios/Runner/`
5. Run `flutterfire configure` to generate `firebase_options.dart`

### Step 3: Run the App
```bash
flutter run
```

### Step 4: Test the App

**Register a New User:**
1. Wait for splash screen
2. Tap "Register"
3. Fill in details
4. Start chatting!

**Default Test Credentials** (after you create them):
- Email: test@example.com
- Password: test123456

---

## 📱 Features to Test

### ✅ Authentication
- [ ] Register new account
- [ ] Login with email/password
- [ ] Forgot password
- [ ] Logout

### ✅ Message Boards
- [ ] View all boards
- [ ] Open General board
- [ ] Send a message
- [ ] See real-time updates

### ✅ Profile
- [ ] View profile
- [ ] Edit profile information
- [ ] Save changes

### ✅ Settings
- [ ] Change email
- [ ] Change password
- [ ] Logout

---

## 🐛 Common Issues

### "Firebase not initialized"
**Fix:** Run `flutterfire configure`

### "Build failed"
**Fix:** Run `flutter clean && flutter pub get`

### "Messages not showing"
**Fix:** Check Firestore rules in Firebase Console

---

## 📞 Need Help?

1. Check `README.md` for detailed instructions
2. Verify Firebase setup in console
3. Run `flutter doctor` to check environment
4. Check Firestore rules are properly set

---

**Enjoy your Message Board App! 🎉**
