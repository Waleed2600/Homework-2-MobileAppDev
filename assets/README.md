# Assets Directory

This directory is for storing app assets like images and icons.

## Structure

- `images/` - Application images, logos, backgrounds
- `icons/` - Custom icons and icon assets

## Note

This app currently uses Material Icons which are built into Flutter, so no custom icon files are needed. However, this directory structure is here if you want to add custom assets in the future.

## Adding Custom Assets

1. Place your image/icon files in the appropriate folder
2. Update `pubspec.yaml` to reference the assets:

```yaml
flutter:
  assets:
    - assets/images/my_image.png
    - assets/icons/my_icon.png
```

3. Use them in your code:

```dart
Image.asset('assets/images/my_image.png')
```
