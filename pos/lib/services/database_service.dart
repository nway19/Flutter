import '../models/customer.dart';
import '../models/product.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseService {
  static Database? _database;
  static const String tablecustomer = 'customer';
  static const String tableproduct = 'product';
  static const String tableorder = 'order';
  static const String dbname = 'pos.db';
  
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), dbname);
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
CREATE TABLE $tablecustomer(
id INTEGER PRIMARY KEY AUTOINCREMENT,
name TEXT,
phone TEXT,
email TEXT
)
''');
  }

  Future<int> cussave(Customer c) async {
    final map = c.toMap();
    map.remove('id');
    return await (await database).insert(tablecustomer, map);
  }

  Future<List<Customer>> cusgetAll() async => (await (await database).query(
    tablecustomer,
  )).map((m) => Customer.fromMap(m)).toList();

  Future<Customer?> cusgetById(int id) async {
    final maps = await (await database).query(
      tablecustomer,
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isEmpty) return null;
    return Customer.fromMap(maps.first);
  }

  Future<int> cusupdate(Customer c) async => await (await database).update(
    tablecustomer,
    c.toMap(),
    where: 'id = ?',
    whereArgs: [c.id],
  );

  Future<int> cusdelete(int id) async => await (await database).delete(
    tablecustomer,
    where: 'id = ?',
    whereArgs: [id],
  );
}
