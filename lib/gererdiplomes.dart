// lib/gererdiplomes.dart
import 'package:flutter/material.dart';
import 'diplome.dart';
import 'form_diplome.dart';

class Gererdiplomes extends StatefulWidget {
  static const String routeName = '/gererdiplomes';

  const Gererdiplomes({super.key});

  @override
  State<Gererdiplomes> createState() => _GererdiplomesState();
}

class _GererdiplomesState extends State<Gererdiplomes> {
  final List<Diplome> lesDiplomes = [
    Diplome(numero: 1001, titre: "Licence Informatique", mention: "Bien"),
    Diplome(numero: 1002, titre: "Master Réseaux", mention: "Assez Bien"),
  ];

  void _ajouterDiplome(Diplome d) {
    setState(() {
      lesDiplomes.add(d);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Gérer Diplômes")),
      body: Column(
        children: [
          // Formulaire d'ajout
          FormDiplome(onAdd: _ajouterDiplome),

          // Séparateur
          Divider(),

          // Liste des diplômes
          Expanded(
            child: lesDiplomes.isEmpty
                ? Center(child: Text("Pas encore de diplômes"))
                : ListView.builder(
                    itemCount: lesDiplomes.length,
                    itemBuilder: (context, index) {
                      final dip = lesDiplomes[index];
                      return ListTile(
                        leading: Icon(Icons.school),
                        title: Text(dip.titre),
                        subtitle: Text("N° ${dip.numero}"),
                        trailing: Icon(Icons.arrow_forward_ios),
                        onTap: () {
                          // Pour l'instant juste un AlertDialog simple
                          showDialog(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: Text(dip.titre),
                              content: Text(
                                "Numéro : ${dip.numero}\nMention : ${dip.mention}",
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: Text("OK"),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
