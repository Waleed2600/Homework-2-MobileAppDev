# Android Configuration for Firebase

## Files That Will Be Created by FlutterFire CLI

After running `flutterfire configure`, these files will be automatically generated or modified:

### 1. `android/app/google-services.json`
This file contains your Firebase Android configuration and will be placed here automatically.

### 2. `android/build.gradle`
The FlutterFire CLI will add the Google Services plugin. It should contain:

```gradle
buildscript {
    ext.kotlin_version = '1.7.10'
    repositories {
        google()
        mavenCentral()
    }
    dependencies {
        classpath 'com.android.tools.build:gradle:7.3.0'
        classpath "org.jetbrains.kotlin:kotlin-gradle-plugin:$kotlin_version"
        // Add this line for Firebase
        classpath 'com.google.gms:google-services:4.3.15'
    }
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}
```

### 3. `android/app/build.gradle`
The FlutterFire CLI will add the Google Services plugin at the bottom:

```gradle
// ... existing configuration ...

android {
    compileSdkVersion 33
    
    defaultConfig {
        applicationId "com.example.message_board_app"
        minSdkVersion 21  // Firebase requires at least 21
        targetSdkVersion 33
        versionCode 1
        versionName "1.0"
        multiDexEnabled true  // Required for Firebase
    }
    
    // ... rest of configuration ...
}

dependencies {
    // ... existing dependencies ...
}

// Add this line at the very bottom
apply plugin: 'com.google.gms.google-services'
```

## Verification Steps

After `flutterfire configure` completes:

1. Check that `android/app/google-services.json` exists
2. Check that `android/build.gradle` has the classpath
3. Check that `android/app/build.gradle` has `apply plugin` at the bottom
4. Verify minSdkVersion is at least 21

## Common Issues

### Issue: "Could not find google-services.json"
**Fix:** Re-run `flutterfire configure` and ensure Android is selected

### Issue: "Minimum SDK version too low"
**Fix:** In `android/app/build.gradle`, set `minSdkVersion` to at least 21

### Issue: "Duplicate class found"
**Fix:** Clean and rebuild:
```powershell
flutter clean
flutter pub get
flutter run
```

## Manual Configuration (If Needed)

If `flutterfire configure` doesn't work, you can manually:

1. Download `google-services.json` from Firebase Console:
   - Go to Project Settings → Your apps → Android app
   - Click "Download google-services.json"
   - Place in `android/app/`

2. Add to `android/build.gradle`:
```gradle
classpath 'com.google.gms:google-services:4.3.15'
```

3. Add to bottom of `android/app/build.gradle`:
```gradle
apply plugin: 'com.google.gms.google-services'
```
