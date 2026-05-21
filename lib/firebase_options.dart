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
        return macos;
      case TargetPlatform.windows:
        return windows;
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
    apiKey: 'AIzaSyDhdnuayzlvyTYmWDrBezn7RHkd3jLzd6c',
    appId: '1:691497958911:web:11e764aef566b70ab4fbca',
    messagingSenderId: '691497958911',
    projectId: 'nutrivision-435fd',
    authDomain: 'nutrivision-435fd.firebaseapp.com',
    storageBucket: 'nutrivision-435fd.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAniUs2C3b03qTUTBOORktU-VmjP04jOzo',
    appId: '1:691497958911:android:7527082b43a8cb36b4fbca',
    messagingSenderId: '691497958911',
    projectId: 'nutrivision-435fd',
    storageBucket: 'nutrivision-435fd.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyAY4KMpQZknaRIu325wEnKhUJ4ZrtksOgs',
    appId: '1:691497958911:ios:15802a5a32953718b4fbca',
    messagingSenderId: '691497958911',
    projectId: 'nutrivision-435fd',
    storageBucket: 'nutrivision-435fd.firebasestorage.app',
    iosClientId: '691497958911-f3g52j6c7h0el87k1mija7kiqh7hnr5t.apps.googleusercontent.com',
    iosBundleId: 'com.example.nutrition',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyAY4KMpQZknaRIu325wEnKhUJ4ZrtksOgs',
    appId: '1:691497958911:ios:15802a5a32953718b4fbca',
    messagingSenderId: '691497958911',
    projectId: 'nutrivision-435fd',
    storageBucket: 'nutrivision-435fd.firebasestorage.app',
    iosClientId: '691497958911-f3g52j6c7h0el87k1mija7kiqh7hnr5t.apps.googleusercontent.com',
    iosBundleId: 'com.example.nutrition',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDhdnuayzlvyTYmWDrBezn7RHkd3jLzd6c',
    appId: '1:691497958911:web:7f44b358af681034b4fbca',
    messagingSenderId: '691497958911',
    projectId: 'nutrivision-435fd',
    authDomain: 'nutrivision-435fd.firebaseapp.com',
    storageBucket: 'nutrivision-435fd.firebasestorage.app',
  );
}
