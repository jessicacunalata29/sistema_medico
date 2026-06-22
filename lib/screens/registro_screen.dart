import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {

  final correoController = TextEditingController();

  final passwordController = TextEditingController();

  String rolSeleccionado = 'Usuario';

  bool ocultarPassword = true;

  bool cargando = false;

  Future<void> registrar() async {

    final correo = correoController.text.trim();

    final password = passwordController.text.trim();

    if (correo.isEmpty || password.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Completa todos los campos'),
        ),
      );

      return;
    }

    setState(() {
      cargando = true;
    });

    try {

      final db = DatabaseHelper();

      await db.insertarUsuario({

        'correo': correo,

        'password': password,

        'rol': rolSeleccionado,

      });

      setState(() {
        cargando = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Usuario registrado correctamente'),
        ),
      );

      Navigator.pop(context);

    } catch (e) {

      setState(() {
        cargando = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Crear cuenta'),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            DropdownButtonFormField<String>(

              value: rolSeleccionado,

              decoration: const InputDecoration(
                labelText: 'Rol',
              ),

              items: const [

                DropdownMenuItem(
                  value: 'Administrador',
                  child: Text('Administrador'),
                ),

                DropdownMenuItem(
                  value: 'Usuario',
                  child: Text('Usuario'),
                ),

              ],

              onChanged: (value) {

                setState(() {

                  rolSeleccionado = value!;

                });

              },
            ),

            const SizedBox(height: 20),

            TextField(

              controller: correoController,

              decoration: const InputDecoration(
                labelText: 'Correo',
              ),
            ),

            const SizedBox(height: 20),

            TextField(

              controller: passwordController,

              obscureText: ocultarPassword,

              decoration: InputDecoration(

                labelText: 'Contraseña',

                suffixIcon: IconButton(

                  icon: Icon(

                    ocultarPassword

                        ? Icons.visibility_off

                        : Icons.visibility,

                  ),

                  onPressed: () {

                    setState(() {

                      ocultarPassword = !ocultarPassword;

                    });

                  },
                ),
              ),
            ),

            const SizedBox(height: 30),

            cargando

                ? const CircularProgressIndicator()

                : ElevatedButton(

                    onPressed: registrar,

                    child: const Text('Registrarse'),

                  ),
          ],
        ),
      ),
    );
  }
}