import 'package:flutter/material.dart';

class SobreScreen extends StatelessWidget {
  const SobreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sobre")),
      body: const Center(
        child: Text("Você abriu a tela Sobre!", style: TextStyle(fontSize: 20)),
      ),
    );
  }
}
