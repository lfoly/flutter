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
      case TargetPlatform.iOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for ios - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        return linux;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: "AIzaSyA_tdhWZm5fRzxYNdh-DXgX-lnPqiomcjY",
    authDomain: "topicos-26-1.firebaseapp.com",
    projectId: "topicos-26-1",
    storageBucket: "topicos-26-1.firebasestorage.app",
    messagingSenderId: "720771487640",
    appId: "1:720771487640:web:8357144e77b0926685fded",
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: "AIzaSyA_tdhWZm5fRzxYNdh-DXgX-lnPqiomcjY",
    authDomain: "topicos-26-1.firebaseapp.com",
    projectId: "topicos-26-1",
    storageBucket: "topicos-26-1.firebasestorage.app",
    messagingSenderId: "720771487640",
    appId: "1:720771487640:web:8357144e77b0926685fded",
  );

  static const FirebaseOptions linux = FirebaseOptions(
    apiKey: "AIzaSyA_tdhWZm5fRzxYNdh-DXgX-lnPqiomcjY",
    authDomain: "topicos-26-1.firebaseapp.com",
    projectId: "topicos-26-1",
    storageBucket: "topicos-26-1.firebasestorage.app",
    messagingSenderId: "720771487640",
    appId: "1:720771487640:web:8357144e77b0926685fded",
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: "AIzaSyA_tdhWZm5fRzxYNdh-DXgX-lnPqiomcjY",
    authDomain: "topicos-26-1.firebaseapp.com",
    projectId: "topicos-26-1",
    storageBucket: "topicos-26-1.firebasestorage.app",
    messagingSenderId: "720771487640",
    appId: "1:720771487640:web:8357144e77b0926685fded",
  );
}
