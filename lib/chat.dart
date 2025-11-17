// lib/chat.dart
import 'package:flutter/material.dart';
import 'form_chat.dart';

class Chat extends StatefulWidget {
  static const String routeName = '/chat';

  const Chat({super.key});

  @override
  State<Chat> createState() => _ChatState();
}

class _ChatState extends State<Chat> {
  final List<String> messages = []; // Liste des messages

  void _addChat(String m) {
    if (m.isNotEmpty) {
      setState(() {
        messages.add(m);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Chat")),
      body: Column(
        children: [
          // Liste des messages (prend tout l'espace restant)
          Expanded(
            child: messages.isEmpty
                ? Center(child: Text("Aucun message pour l'instant"))
                : ListView.builder(
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(messages[index]),
                        leading: CircleAvatar(child: Text("${index + 1}")),
                      );
                    },
                  ),
          ),

          // Formulaire en bas
          FormChat(onSubmit: _addChat), // Callback passé au fils
        ],
      ),
    );
  }
}
