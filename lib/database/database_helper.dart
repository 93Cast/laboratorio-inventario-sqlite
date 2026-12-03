
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import '../models/producto.dart';

class DatabaseHelper {
  // Instancia única (Singleton)
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  // Obtener conexión
  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDatabase();
    return _database!;
  }

  // Inicializar base de datos
  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();

    final path = join(databasePath, 'inventario.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _crearTablas,
    );
  }

  // Crear tabla productos
  Future<void> _crearTablas(
    Database db,
    int version,
  ) async {
    await db.execute('''
      CREATE TABLE productos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL,
        descripcion TEXT,
        precio REAL NOT NULL CHECK (precio >= 0),
        cantidad INTEGER NOT NULL CHECK (cantidad >= 0)
      )
    ''');
  }

  // INSERT: Registrar producto
  Future<int> insertarProducto(Producto producto) async {
    try {
      final db = await database;

      final datos = producto.toMap();
      datos.remove('id');

      return await db.insert(
        'productos',
        datos,
      );
    } catch (e) {
      throw Exception('Error al insertar producto: $e');
    }
  }

  // SELECT: Consultar todos los productos
  Future<List<Producto>> obtenerProductos() async {
    try {
      final db = await database;

      final resultado = await db.query(
        'productos',
        orderBy: 'nombre ASC',
      );

      return resultado.map((registro) {
        return Producto.fromMap(registro);
      }).toList();
    } catch (e) {
      throw Exception('Error al consultar productos: $e');
    }
  }

  // UPDATE: Actualizar producto
  Future<int> actualizarProducto(Producto producto) async {
    try {
      final db = await database;

      if (producto.id == null) {
        throw Exception('El producto no tiene identificador.');
      }

      final datos = producto.toMap();
      datos.remove('id');

      return await db.update(
        'productos',
        datos,
        where: 'id = ?',
        whereArgs: [producto.id],
      );
    } catch (e) {
      throw Exception('Error al actualizar producto: $e');
    }
  }

  // DELETE: Eliminar producto
  Future<int> eliminarProducto(int id) async {
    try {
      final db = await database;

      return await db.delete(
        'productos',
        where: 'id = ?',
        whereArgs: [id],
      );
    } catch (e) {
      throw Exception('Error al eliminar producto: $e');
    }
  }
}
