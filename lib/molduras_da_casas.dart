import 'package:flutter/material.dart';

class MoldurasDaCasasScreen extends StatelessWidget {
  const MoldurasDaCasasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Molduras da Casas")),
      body: const Center(
        child: Text(
          "Você abriu a tela Molduras da Casas!",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
