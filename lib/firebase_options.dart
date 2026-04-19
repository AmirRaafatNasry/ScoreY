import 'package:firebase_core/firebase_core.dart';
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
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not configured for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCCNLH6Wyahbz1HO02TmNdcz6QIYh4H7t4',
    appId: '1:42596152270:web:e8a49d6011fba68388b19f',
    messagingSenderId: '42596152270',
    projectId: 'scorey-a85ce',
    authDomain: 'scorey-a85ce.firebaseapp.com',
    storageBucket: 'scorey-a85ce.firebasestorage.app',
    measurementId: 'G-3YL2N3EYVQ',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyC-5ew2dfINdAjJqu774_JiAO7-Z0ASuR4',
    appId: '1:42596152270:android:c176c7023dc1d81188b19f',
    messagingSenderId: '42596152270',
    projectId: 'scorey-a85ce',
    storageBucket: 'scorey-a85ce.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCoFzx386fRVRqAn2WmVXIhUI7orm2XwL0',
    appId: '1:42596152270:ios:e7fd9df5130abf8488b19f',
    messagingSenderId: '42596152270',
    projectId: 'scorey-a85ce',
    storageBucket: 'scorey-a85ce.firebasestorage.app',
    iosBundleId: 'com.example.scorey',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyCoFzx386fRVRqAn2WmVXIhUI7orm2XwL0',
    appId: '1:42596152270:ios:e7fd9df5130abf8488b19f',
    messagingSenderId: '42596152270',
    projectId: 'scorey-a85ce',
    storageBucket: 'scorey-a85ce.firebasestorage.app',
    iosBundleId: 'com.example.scorey',
  );
}
