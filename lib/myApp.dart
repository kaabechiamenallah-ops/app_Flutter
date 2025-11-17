// lib/myApp.dart
import 'package:flutter/material.dart';
import 'index.dart';
import 'chat.dart';
import 'gererdiplomes.dart';
import 'listeEtudiants.dart'; // ← Ajoute cette ligne

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => Index(),
        '/chat': (context) => Chat(),
        Gererdiplomes.routeName: (context) => Gererdiplomes(),
        ListeEtudiants.routeName: (context) =>
            ListeEtudiants(), // ← Nouvelle route
      },
    );
  }
}
