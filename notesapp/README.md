# Simple Notes App - Flutter Project

This is the main Flutter application folder for the Notes App project.

## Quick Start

### 1. Install Flutter Dependencies
```bash
flutter pub get
```

### 2. Run the App
```bash
flutter run
```

### 3. Build for Release (Android)
```bash
flutter build apk --release
```

### 4. Build for Release (iOS)
```bash
flutter build ios --release
```

## Project Contents

- **lib/** - All Dart code for the application
  - `main.dart` - App entry point
  - `models/` - Data models
  - `services/` - API services
  - `blocs/` - State management
  - `screens/` - App screens
  - `widgets/` - Reusable widgets

- **android/** - Android-specific code
- **ios/** - iOS-specific code
- **web/** - Web platform code
- **windows/** - Windows desktop code
- **linux/** - Linux desktop code
- **macos/** - macOS desktop code

## Key Files to Know

1. **pubspec.yaml** - Package dependencies and metadata
2. **lib/main.dart** - Application setup and theme
3. **lib/blocs/note_bloc.dart** - Main business logic
4. **lib/screens/home_screen.dart** - Main user interface

## API Details

**API**: JSONPlaceholder
**Base URL**: https://jsonplaceholder.typicode.com
**Endpoint**: /posts (treated as notes)

## Beginner Tips

1. All code files have detailed comments explaining how things work
2. The BLoC pattern handles all app logic - start there!
3. API calls are isolated in `api_service.dart`
4. UI is separated into screens and widgets
5. States are managed through BLoC events and states

## Common Commands

```bash
# Format code
flutter format lib/

# Analyze code for issues
flutter analyze

# Run with profiling
flutter run --profile

# Get app size info
flutter build apk --analyze-size
```

## Troubleshooting

**App won't start?**
- Run `flutter clean`
- Run `flutter pub get`
- Restart your IDE

**API not working?**
- Check internet connection
- Verify JSONPlaceholder is accessible
- Check console for error messages

**Hot reload not working?**
- Try Hot Restart (Ctrl+Shift+F5)
- Stop and restart the app

## Next Steps

Once you understand this app, try:
1. Adding local database support (Hive/SQLite)
2. Implementing search functionality
3. Adding categories to notes
4. Creating a settings screen
5. Implementing dark mode

---

For more information, see the main README.md in the parent directory.

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
