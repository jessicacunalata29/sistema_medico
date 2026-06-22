import 'package:flutter/material.dart';

import 'screens/splash_screen.dart';

void main() {

  WidgetsFlutterBinding.ensureInitialized();

  runApp(const SistemaMedico());

}

class SistemaMedico extends StatelessWidget {

  const SistemaMedico({super.key});

  @override

  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: 'MediCare Plus',

      theme: ThemeData(

        useMaterial3: true,

        primaryColor: const Color(0xFF6A1B9A),

        scaffoldBackgroundColor:

            const Color(0xFFF7F8FC),

        appBarTheme: const AppBarTheme(

          backgroundColor:

              Color(0xFF6A1B9A),

          foregroundColor:

              Colors.white,

          centerTitle: true,

          elevation: 0,

        ),

      ),

      home: const SplashScreen(),

    );

  }

}