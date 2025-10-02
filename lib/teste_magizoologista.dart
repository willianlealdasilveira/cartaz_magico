import 'package:flutter/material.dart';

class TesteMagizoologistaScreen extends StatelessWidget {
  const TesteMagizoologistaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Teste Magizoologista")),
      body: const Center(
        child: Text(
          "Você abriu a tela Teste Magizoologista!",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
