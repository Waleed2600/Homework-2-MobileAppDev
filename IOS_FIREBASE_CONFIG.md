# iOS Configuration for Firebase

## Files That Will Be Created by FlutterFire CLI

After running `flutterfire configure`, these files will be automatically generated or placed:

### 1. `ios/Runner/GoogleService-Info.plist`
This file contains your Firebase iOS configuration and will be placed here automatically.

### 2. `ios/Runner.xcworkspace`
The Xcode workspace will be configured to include Firebase.

### 3. `ios/Podfile`
The FlutterFire CLI will ensure this is configured correctly.

## Configuration Details

The `ios/Podfile` should have:

```ruby
# Uncomment this line to define a global platform for your project
platform :ios, '12.0'  # Firebase requires at least iOS 11

# CocoaPods analytics sends network stats synchronously affecting flutter build latency.
ENV['COCOAPODS_DISABLE_STATS'] = 'true'

project 'Runner', {
  'Debug' => :debug,
  'Profile' => :release,
  'Release' => :release,
}

def flutter_root
  generated_xcode_build_settings_path = File.expand_path(File.join('..', 'Flutter', 'Generated.xcconfig'), __FILE__)
  unless File.exist?(generated_xcode_build_settings_path)
    raise "#{generated_xcode_build_settings_path} must exist. If you're running pod install manually, make sure flutter pub get is executed first"
  end

  File.foreach(generated_xcode_build_settings_path) do |line|
    matches = line.match(/FLUTTER_ROOT\=(.*)/)
    return matches[1].strip if matches
  end
  raise "FLUTTER_ROOT not found in #{generated_xcode_build_settings_path}. Try deleting Generated.xcconfig, then run flutter pub get"
end

require File.expand_path(File.join('packages', 'flutter_tools', 'bin', 'podhelper'), flutter_root)

flutter_ios_podfile_setup

target 'Runner' do
  use_frameworks!
  use_modular_headers!

  flutter_install_all_ios_pods File.dirname(File.realpath(__FILE__))
end

post_install do |installer|
  installer.pods_project.targets.each do |target|
    flutter_additional_ios_build_settings(target)
  end
end
```

## Installation Steps After FlutterFire Configure

If you're on macOS:

```bash
# Navigate to iOS directory
cd ios

# Install CocoaPods dependencies
pod install

# Go back to project root
cd ..
```

If you're on Windows (and only building for Android):
- You can skip iOS configuration
- Or you'll need a Mac to build iOS apps

## Verification Steps

After `flutterfire configure` and `pod install`:

1. Check that `ios/Runner/GoogleService-Info.plist` exists
2. Check that `ios/Podfile.lock` was created
3. Verify the Firebase pods were installed

## Common Issues

### Issue: "GoogleService-Info.plist not found"
**Fix:** Re-run `flutterfire configure` and ensure iOS is selected

### Issue: "Pod install fails"
**Fix:** Update CocoaPods:
```bash
sudo gem install cocoapods
pod repo update
cd ios
pod install --repo-update
```

### Issue: "Minimum iOS version"
**Fix:** In `ios/Podfile`, ensure:
```ruby
platform :ios, '12.0'
```

## Manual Configuration (If Needed)

If `flutterfire configure` doesn't work, you can manually:

1. Download `GoogleService-Info.plist` from Firebase Console:
   - Go to Project Settings → Your apps → iOS app
   - Click "Download GoogleService-Info.plist"

2. Add to Xcode:
   - Open `ios/Runner.xcworkspace` in Xcode
   - Right-click "Runner" folder
   - Select "Add Files to Runner"
   - Choose the downloaded plist file
   - ✅ Check "Copy items if needed"
   - ✅ Check "Runner" target
   - Click "Add"

3. Verify in Xcode:
   - Select Runner target
   - Go to "Build Phases"
   - Check that GoogleService-Info.plist is in "Copy Bundle Resources"

## Note for Windows Users

You can develop and test on Android even if you don't have a Mac. iOS configuration can be done later or by someone with macOS access. The Firebase services will work on Android independently.
