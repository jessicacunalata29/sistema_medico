import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class CitasScreen extends StatefulWidget {
  const CitasScreen({super.key});

  @override
  State<CitasScreen> createState() => _CitasScreenState();
}

class _CitasScreenState extends State<CitasScreen> {

  final db = DatabaseHelper();
  List<Map<String, dynamic>> citas = [];

  final paciente = TextEditingController();
  final medico = TextEditingController();
  final fecha = TextEditingController();
  final hora = TextEditingController();

  @override
  void initState() {
    super.initState();
    cargar();
  }

  void cargar() async {
    final data = await db.obtenerCitas();
    setState(() => citas = data);
  }

  void guardar() async {
    await db.insertarCita({
      'paciente': paciente.text,
      'medico': medico.text,
      'fecha': fecha.text,
      'hora': hora.text,
    });

    Navigator.pop(context);
    cargar();
  }

  void form() {
    showModalBottomSheet(
      context: context,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            TextField(controller: paciente, decoration: const InputDecoration(labelText: "Paciente")),
            TextField(controller: medico, decoration: const InputDecoration(labelText: "Médico")),
            TextField(controller: fecha, decoration: const InputDecoration(labelText: "Fecha")),
            TextField(controller: hora, decoration: const InputDecoration(labelText: "Hora")),

            ElevatedButton(
              onPressed: guardar,
              child: const Text("Guardar Cita"),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Citas")),
      floatingActionButton: FloatingActionButton(
        onPressed: form,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: citas.length,
        itemBuilder: (context, i) {
          final c = citas[i];
          return Card(
            child: ListTile(
              leading: const Icon(Icons.calendar_month),
              title: Text("${c['paciente']} - ${c['medico']}"),
              subtitle: Text("${c['fecha']} ${c['hora']}"),
            ),
          );
        },
      ),
    );
  }
}