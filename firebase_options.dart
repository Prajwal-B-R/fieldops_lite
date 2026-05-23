import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError('Unsupported platform');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBERuiJlgQ-wsIRaQ5_nBaRTqPqylKb2ZQ',
    appId: '1:602443634859:android:8118eb38d2a59f03c83fee',
    messagingSenderId: '602443634859',
    projectId: 'fieldops-lite-254a7',
    storageBucket: 'fieldops-lite-254a7.firebasestorage.app',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBERuiJlgQ-wsIRaQ5_nBaRTqPqylKb2ZQ',
    appId: '1:602443634859:web:65ef6187ae555f31c83fee',
    messagingSenderId: '602443634859',
    projectId: 'fieldops-lite-254a7',
    storageBucket: 'fieldops-lite-254a7.firebasestorage.app',
    authDomain: 'fieldops-lite-254a7.firebaseapp.com',
  );
}