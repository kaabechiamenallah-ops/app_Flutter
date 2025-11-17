import 'package:flutter/material.dart';

class Gererdiplomes extends StatelessWidget {
  static const String routeName = '/gererdiplomes'; // ← nom de route ici

  const Gererdiplomes({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Gerer Diplomes"),
      ),
      body: Center(
        child: Text("Page des diplomes"),
      ),
    );
  }
}
