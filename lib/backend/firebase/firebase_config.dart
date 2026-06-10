import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBcsTOxxO9386lGMUnvvA_xBHggn0EeuH8",
            authDomain: "parchemos-app-3f3b7.firebaseapp.com",
            projectId: "parchemos-app-3f3b7",
            storageBucket: "parchemos-app-3f3b7.appspot.com",
            messagingSenderId: "223560237351",
            appId: "1:223560237351:web:b73b7bc0df7723ad136902",
            measurementId: "G-Y51DSC214S"));
  } else {
    await Firebase.initializeApp();
  }
}
