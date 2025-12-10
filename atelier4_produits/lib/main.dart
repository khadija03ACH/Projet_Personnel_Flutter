import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'login_ecran.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const Atelier4ProduitsApp());
}

class Atelier4ProduitsApp extends StatelessWidget {
  const Atelier4ProduitsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Atelier 4 Produits',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const LoginEcran(),
    );
  }
}
