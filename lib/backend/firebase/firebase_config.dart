import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyAk-H-mkqSZlBCyikbBeOOtDQjoMIR9V1w",
            authDomain: "inventario-666ee.firebaseapp.com",
            projectId: "inventario-666ee",
            storageBucket: "inventario-666ee.firebasestorage.app",
            messagingSenderId: "140319514583",
            appId: "1:140319514583:web:826e757296e836b32f3592",
            measurementId: "G-XWDQ4795ZJ"));
  } else {
    await Firebase.initializeApp();
  }
}
