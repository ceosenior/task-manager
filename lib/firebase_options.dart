// ignore_for_file: type=lint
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
        return ios;
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyC4TAvPKJwqSuEcidxK2Sn4leJ7ZnGgRZ4',
    appId: '1:778283402582:web:4af6dcf6ead95a2107c2f7',
    messagingSenderId: '778283402582',
    projectId: 'task-app-cf01f',
    authDomain: 'task-app-cf01f.firebaseapp.com',
    storageBucket: 'task-app-cf01f.firebasestorage.app',
    measurementId: 'G-D5LGDRSDRH',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyB9qDTe5PxDzzpwaDLAvT7SEx1Zaw7CsuY',
    appId: '1:778283402582:android:9a13d6931af1ac9007c2f7',
    messagingSenderId: '778283402582',
    projectId: 'task-app-cf01f',
    storageBucket: 'task-app-cf01f.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDqZ67VD-dIG7rEJevykL_P5a7rBzdecMs',
    appId: '1:778283402582:ios:cee10700c601460407c2f7',
    messagingSenderId: '778283402582',
    projectId: 'task-app-cf01f',
    storageBucket: 'task-app-cf01f.firebasestorage.app',
    iosBundleId: 'com.ceosenior.taskApp',
  );
}
