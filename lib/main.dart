import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/welcome_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyAlueHkunIMb4aJm2FcU7p6bpaJ7wwZXqw",
      authDomain: "ea-store-fa5cb.firebaseapp.com",
      databaseURL: "https://ea-store-fa5cb-default-rtdb.firebaseio.com",
      projectId: "ea-store-fa5cb",
      storageBucket: "ea-store-fa5cb.firebasestorage.app",
      messagingSenderId: "209664888387",
      appId: "1:209664888387:android:c384dd5710144379cd4ef6",
    ),
  );
  runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: WelcomeScreen()));
}
