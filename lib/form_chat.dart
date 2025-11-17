// lib/form_chat.dart
import 'package:flutter/material.dart';

class FormChat extends StatelessWidget {
  final Function(String) onSubmit; // Callback vers le parent
  final TextEditingController controller = TextEditingController();

  FormChat({required this.onSubmit, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: "Écrivez un message...",
                border: OutlineInputBorder(),
              ),
            ),
          ),
          SizedBox(width: 8),
          FilledButton(
            onPressed: () {
              final text = controller.text.trim();
              if (text.isNotEmpty) {
                onSubmit(text); // Appelle la fonction du parent
                controller.clear();
              }
            },
            child: Text("Envoyer"),
          ),
        ],
      ),
    );
  }
}
