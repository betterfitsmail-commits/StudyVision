# StudyVision

AI Smart Glasses Companion App built with Flutter.

## Features

- **Splash Screen**: Animated typing effect with "StudyVision" branding
- **Home**: Connect StudyVision glasses via Bluetooth
- **History**: View AI-generated history and interactions
- **Prompt AI**: Customize AI behavior and prompts
- **Settings**: Configure app preferences and device settings

## Getting Started

### Prerequisites

- Flutter SDK (3.9.2 or higher)
- Xcode (for iOS development)
- CocoaPods (for iOS dependencies)

### Installation

1. Clone or download this project
2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. For iOS, install CocoaPods dependencies:
   ```bash
   cd ios
   pod install
   cd ..
   ```

### Running the App

**iOS Simulator:**
```bash
flutter run -d "iPhone 16e"
```

**Or open in Xcode:**
```bash
open ios/Runner.xcworkspace
```
Then select a simulator and click Run (▶️)

**Web (for testing):**
```bash
flutter run -d chrome
```

## Project Structure

```
lib/
  main.dart              # App entry point
  core/
    theme.dart           # App theme and colors
  screens/
    splash_screen.dart   # Animated splash screen
    main_shell.dart      # Bottom navigation shell
    home_page.dart       # Bluetooth connection page
    history_page.dart    # AI history page
    prompt_ai_page.dart  # AI prompt customization
    settings_page.dart   # App settings
```

## Notes

- This is a UI-only implementation (no actual Bluetooth functionality)
- The app uses a light bluish theme
- Typing animation repeats every 10 seconds on splash screen
