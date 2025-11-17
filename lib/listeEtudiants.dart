import 'package:flutter/material.dart';
import 'etudiant.dart';
import 'detailsEtudiant.dart';

class ListeEtudiants extends StatelessWidget {
  static const String routeName = '/listeEtudiants';
  final List<Etudiant> etudiants = [
    Etudiant(
        name: "Aymen", cin: 12345678, photoUrl: "https://picsum.photos/200"),
    Etudiant(
        name: "Sana", cin: 87654321, photoUrl: "https://picsum.photos/201"),
    Etudiant(
        name: "Kaïs", cin: 11223344, photoUrl: "https://picsum.photos/202"),
    Etudiant(
        name: "Nour", cin: 44332211, photoUrl: "https://picsum.photos/203"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Liste Étudiants")),
      body: GridView.builder(
        itemCount: etudiants.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, crossAxisSpacing: 8, mainAxisSpacing: 8),
        itemBuilder: (context, index) {
          final e = etudiants[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailsEtudiant(etudiant: e),
                ),
              );
            },
            child: Column(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(e.photoUrl),
                  radius: 40,
                ),
                Text(e.name),
              ],
            ),
          );
        },
      ),
    );
  }
}
