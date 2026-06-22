import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {

  static Database? _db;

  Future<Database> get database async {

    if (_db != null) return _db!;

    _db = await _initDB();

    return _db!;
  }

  Future<Database> _initDB() async {

    final path = join(

      await getDatabasesPath(),

      'medicare.db',

    );

    return await openDatabase(

      path,

      version: 1,

      onCreate: (db, version) async {

        // TABLA USUARIOS

        await db.execute('''

          CREATE TABLE usuarios(

            id INTEGER PRIMARY KEY AUTOINCREMENT,

            correo TEXT,

            password TEXT,

            rol TEXT

          )

        ''');

        // TABLA PACIENTES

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

        // TABLA MEDICOS

        await db.execute('''

          CREATE TABLE medicos(

            id INTEGER PRIMARY KEY AUTOINCREMENT,

            nombre TEXT,

            especialidad TEXT,

            telefono TEXT,

            correo TEXT

          )

        ''');

        // TABLA CITAS

        await db.execute('''

          CREATE TABLE citas(

            id INTEGER PRIMARY KEY AUTOINCREMENT,

            paciente TEXT,

            medico TEXT,

            fecha TEXT,

            hora TEXT

          )

        ''');
      },
    );
  }

  // ================= LOGIN =================

  Future<Map<String, dynamic>?> loginUsuario(

    String correo,

    String password,

    String rol,

  ) async {

    final db = await database;

    final resultado = await db.query(

      'usuarios',

      where: 'correo = ? AND password = ? AND rol = ?',

      whereArgs: [

        correo,

        password,

        rol,

      ],
    );

    if (resultado.isNotEmpty) {

      return resultado.first;

    }

    return null;
  }

  // ================= USUARIOS =================

  Future<void> insertarUsuario(

    Map<String, dynamic> data,

  ) async {

    final db = await database;

    await db.insert(

      'usuarios',

      data,

      conflictAlgorithm: ConflictAlgorithm.replace,

    );
  }

  // ================= PACIENTES =================

  Future<void> insertarPaciente(

    Map<String, dynamic> data,

  ) async {

    final db = await database;

    await db.insert(

      'pacientes',

      data,

    );
  }

  Future<List<Map<String, dynamic>>> obtenerPacientes() async {

    final db = await database;

    return await db.query('pacientes');
  }

  // ================= CONTADORES =================

  Future<int> contarPacientes() async {

    final db = await database;

    final res = await db.rawQuery(

      'SELECT COUNT(*) AS total FROM pacientes',

    );

    return res.first['total'] as int;
  }

  Future<int> contarMedicos() async {

    final db = await database;

    final res = await db.rawQuery(

      'SELECT COUNT(*) AS total FROM medicos',

    );

    return res.first['total'] as int;
  }

  Future<int> contarCitas() async {

    final db = await database;

    final res = await db.rawQuery(

      'SELECT COUNT(*) AS total FROM citas',

    );

    return res.first['total'] as int;
  }
}