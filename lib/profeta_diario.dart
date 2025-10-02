import 'package:flutter/material.dart';

class ProfetaDiarioScreen extends StatelessWidget {
  const ProfetaDiarioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profeta Diário")),
      body: const Center(
        child: Text(
          "Você abriu a tela Profeta Diário!",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
