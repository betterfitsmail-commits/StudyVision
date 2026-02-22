// lib/core/firebase_options_placeholder.dart
//
// ⚠️  PLACEHOLDER — Run `flutterfire configure` to generate the real file.
//
// After running the command, either:
//   1. Rename the generated `firebase_options.dart` to replace this file, OR
//   2. Update the import in main.dart to point to the generated file.
//
// The generated file will be at:
//   lib/firebase_options.dart
//
// Until then, Firebase.initializeApp() will use this stub and likely throw
// an error telling you to configure Firebase—which is expected.

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not configured for this platform. '
          'Run `flutterfire configure` to generate firebase_options.dart.',
        );
    }
  }

  // ── Placeholder values — will NOT work until you configure Firebase ──
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'YOUR-ANDROID-API-KEY',
    appId: '1:000000000000:android:0000000000000000',
    messagingSenderId: '000000000000',
    projectId: 'studyvision-app',
    storageBucket: 'studyvision-app.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'YOUR-IOS-API-KEY',
    appId: '1:000000000000:ios:0000000000000000',
    messagingSenderId: '000000000000',
    projectId: 'studyvision-app',
    storageBucket: 'studyvision-app.appspot.com',
    iosBundleId: 'com.example.studyvisionApp',
  );
}
