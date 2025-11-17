import 'package:flutter/material.dart';
import 'etudiant.dart';

class DetailsEtudiant extends StatelessWidget {
  final Etudiant etudiant;

  DetailsEtudiant({required this.etudiant});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Détails Étudiant")),
      body: Column(
        children: [
          CircleAvatar(
            backgroundImage: NetworkImage(etudiant.photoUrl),
            radius: 60,
          ),
          Text("Nom : ${etudiant.name}"),
          Text("CIN : ${etudiant.cin}"),
        ],
      ),
    );
  }
}
