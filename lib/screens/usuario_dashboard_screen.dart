import 'package:flutter/material.dart';

class UsuarioDashboardScreen extends StatelessWidget {
  const UsuarioDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Panel Usuario")),
      body: const Center(
        child: Text(
          "Bienvenido Usuario\nAquí puedes ver tus citas y historial",
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}