import 'package:flutter/material.dart';

class DiplomasScreen extends StatelessWidget {
  const DiplomasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Diplomas")),
      body: const Center(
        child: Text(
          "Você abriu a tela Diplomas!",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
