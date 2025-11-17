// lib/index.dart
import 'package:flutter/material.dart';
import 'gererdiplomes.dart';
import 'listeEtudiants.dart'; // ← Ajoute cet import

class Index extends StatelessWidget {
  const Index({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Index"),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Bouton vers Chat
            TextButton(
              onPressed: () {
                Navigator.of(context).pushNamed('/chat');
              },
              child: Text("Gerer Chat"),
            ),

            SizedBox(height: 20),

            // Bouton vers Gerer Diplomes
            TextButton(
              onPressed: () {
                Navigator.of(context).pushNamed(Gererdiplomes.routeName);
              },
              child: Text("Gerer Diplomes"),
            ),

            SizedBox(height: 20),

            // ← NOUVEAU BOUTON VERS LISTE ÉTUDIANTS
            TextButton(
              onPressed: () {
                Navigator.of(context).pushNamed(ListeEtudiants.routeName);
              },
              child: Text("Liste Étudiants"),
            ),
          ],
        ),
      ),
    );
  }
}
