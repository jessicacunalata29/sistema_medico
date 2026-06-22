import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class MedicosScreen extends StatefulWidget {
  const MedicosScreen({super.key});

  @override
  State<MedicosScreen> createState() => _MedicosScreenState();
}

class _MedicosScreenState extends State<MedicosScreen> {

  final db = DatabaseHelper();
  List<Map<String, dynamic>> medicos = [];

  final nombre = TextEditingController();
  final especialidad = TextEditingController();
  final telefono = TextEditingController();
  final correo = TextEditingController();

  @override
  void initState() {
    super.initState();
    cargar();
  }

  void cargar() async {
    final data = await db.obtenerMedicos();
    setState(() => medicos = data);
  }

  void guardar() async {
    await db.insertarMedico({
      'nombre': nombre.text,
      'especialidad': especialidad.text,
      'telefono': telefono.text,
      'correo': correo.text,
    });

    nombre.clear();
    especialidad.clear();
    telefono.clear();
    correo.clear();

    Navigator.pop(context);
    cargar();
  }

  void formulario() {
    showModalBottomSheet(
      context: context,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            TextField(controller: nombre, decoration: const InputDecoration(labelText: "Nombre")),
            TextField(controller: especialidad, decoration: const InputDecoration(labelText: "Especialidad")),
            TextField(controller: telefono, decoration: const InputDecoration(labelText: "Teléfono")),
            TextField(controller: correo, decoration: const InputDecoration(labelText: "Correo")),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: guardar,
              child: const Text("Guardar Médico"),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Médicos")),
      floatingActionButton: FloatingActionButton(
        onPressed: formulario,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: medicos.length,
        itemBuilder: (context, i) {
          final m = medicos[i];
          return Card(
            child: ListTile(
              leading: const Icon(Icons.medical_services),
              title: Text(m['nombre']),
              subtitle: Text(m['especialidad']),
            ),
          );
        },
      ),
    );
  }
}