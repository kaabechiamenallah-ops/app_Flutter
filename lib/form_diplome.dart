// lib/form_diplome.dart
import 'package:flutter/material.dart';
import 'diplome.dart';

class FormDiplome extends StatefulWidget {
  final Function(Diplome) onAdd;

  const FormDiplome({required this.onAdd, super.key});

  @override
  State<FormDiplome> createState() => _FormDiplomeState();
}

class _FormDiplomeState extends State<FormDiplome> {
  final _formKey = GlobalKey<FormState>();
  int numero = 0;
  String titre = '';
  String mention = '';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            TextFormField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Numéro"),
              validator: (v) => v!.isEmpty ? "Obligatoire" : null,
              onSaved: (v) => numero = int.parse(v!),
            ),
            TextFormField(
              decoration: InputDecoration(labelText: "Titre"),
              validator: (v) => v!.isEmpty ? "Obligatoire" : null,
              onSaved: (v) => titre = v!,
            ),
            TextFormField(
              decoration: InputDecoration(labelText: "Mention"),
              validator: (v) => v!.isEmpty ? "Obligatoire" : null,
              onSaved: (v) => mention = v!,
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  _formKey.currentState!.save();
                  widget.onAdd(Diplome(
                    numero: numero,
                    titre: titre,
                    mention: mention,
                  ));
                  _formKey.currentState!.reset();
                }
              },
              child: Text("Ajouter le diplôme"),
            ),
          ],
        ),
      ),
    );
  }
}
