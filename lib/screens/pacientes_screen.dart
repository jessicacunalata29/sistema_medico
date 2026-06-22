import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {

  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  Future<Database> initDB() async {

    String path = join(await getDatabasesPath(), 'medicare.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {

        await db.execute('''
          CREATE TABLE pacientes(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nombre TEXT,
            apellido TEXT,
            edad INTEGER,
            telefono TEXT,
            correo TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE medicos(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nombre TEXT,
            especialidad TEXT,
            telefono TEXT,
            correo TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE citas(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            paciente TEXT,
            medico TEXT,
            fecha TEXT,
            hora TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE historial(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            paciente TEXT,
            diagnostico TEXT,
            tratamiento TEXT,
            fecha TEXT
          )
        ''');

      },
    );
  }

  // ================= PACIENTES =================

  Future<int> insertarPaciente(Map<String, dynamic> data) async {
    final db = await database;
    return await db.insert('pacientes', data);
  }

  Future<List<Map<String, dynamic>>> obtenerPacientes() async {
    final db = await database;
    return await db.query('pacientes');
  }

  Future<int> eliminarPaciente(int id) async {
    final db = await database;
    return await db.delete('pacientes', where: 'id=?', whereArgs: [id]);
  }

  // ================= MEDICOS =================

  Future<int> insertarMedico(Map<String, dynamic> data) async {
    final db = await database;
    return await db.insert('medicos', data);
  }

  Future<List<Map<String, dynamic>>> obtenerMedicos() async {
    final db = await database;
    return await db.query('medicos');
  }

  // ================= CITAS =================

  Future<int> insertarCita(Map<String, dynamic> data) async {
    final db = await database;
    return await db.insert('citas', data);
  }

  Future<List<Map<String, dynamic>>> obtenerCitas() async {
    final db = await database;
    return await db.query('citas');
  }

}