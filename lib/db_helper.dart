import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'product.dart';

class DBHelper {
  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  Future<Database> initDB() async {
    String path = join(await getDatabasesPath(), 'store.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE products (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            price REAL
          )
        ''');
      },
    );
  }

  // INSERT
  Future<int> insertProduct(Product product) async {
    final db = await database;
    return await db.insert('products', product.toMap());
  }

  // SELECT
  Future<List<Product>> getProducts() async {
  final db = await database;
  final List<Map<String, dynamic>> maps =
      await db.query('products');

  return List.generate(maps.length, (i) {
    return Product(
      id: maps[i]['id'],
      name: maps[i]['name'],
      price: maps[i]['price'],
    );
  });
}

  // DELETE
  Future<int> deleteProduct(int id) async {
    final db = await database;
    return await db.delete(
      'products',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
