import 'package:flutter/material.dart';

class HistorialScreen extends StatelessWidget {
  const HistorialScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Historial Clínico")),
      body: ListView(
        padding: const EdgeInsets.all(15),
        children: const [

          Card(child: ListTile(
            leading: Icon(Icons.healing),
            title: Text("Juan Pérez"),
            subtitle: Text("Diagnóstico: Gripe\nTratamiento: Paracetamol"),
          )),

          Card(child: ListTile(
            leading: Icon(Icons.healing),
            title: Text("María López"),
            subtitle: Text("Diagnóstico: Dolor de cabeza\nTratamiento: Descanso"),
          )),

        ],
      ),
    );
  }
}