import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {

  final db = DatabaseHelper();

  int pacientes = 0;
  int medicos = 0;
  int citas = 0;

  @override
  void initState() {
    super.initState();
    cargarDatos();
  }

  Future<void> cargarDatos() async {

    final p = await db.contarPacientes();
    final m = await db.contarMedicos();
    final c = await db.contarCitas();

    setState(() {
      pacientes = p;
      medicos = m;
      citas = c;
    });
  }

  Widget card(String titulo, String valor, IconData icono, Color color) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icono, size: 40, color: color),
            const SizedBox(height: 10),
            Text(
              valor,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(titulo),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Dashboard Médico"),
        backgroundColor: const Color(0xFF6A1B9A),
      ),

      body: RefreshIndicator(
        onRefresh: cargarDatos,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [

            const Text(
              "Panel Administrativo",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              children: [

                card("Pacientes", "$pacientes", Icons.people, Colors.blue),

                card("Médicos", "$medicos", Icons.medical_services, Colors.green),

                card("Citas", "$citas", Icons.calendar_month, Colors.orange),

              ],
            ),

          ],
        ),
      ),
    );
  }
}