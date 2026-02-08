import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform, kIsWeb;

class DefaultFirebaseOptions {
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDFjr6iGLVSGclu3zbNEXzq6XuD9G-obaQ',
    appId: '1:680683278756:android:8ef45373466ff06afab131',
    messagingSenderId: '680683278756',
    projectId: 'chat-app-1f544',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyD7XYoHPnBcQsnB_uz4A8o-pezRjKH3c6A',
    appId: '1:680683278756:web:2574d627c86e8041fab131',
    messagingSenderId: '680683278756',
    projectId: 'chat-app-1f544',
    authDomain: 'chat-app-1f544.firebaseapp.com',
    storageBucket: 'chat-app-1f544.firebasestorage.app',
  );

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
}
