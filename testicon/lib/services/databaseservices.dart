import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/product_model.dart';
import '../models/customer_model.dart';

class Databaseservices {
  static Database? _database;
  static String dbname = 'pos.db';
  static String tbcustomer = 'customers';
  static String tborder = 'orders';
  static String tbproduct = 'products';
  static String tborder_product = 'order_product';
  // static String tbcart = 'cart';

  Future<Database> get database async{
    if(_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async{
    String path = join(await getDatabasesPath(), dbname);
    return await openDatabase(path, version: 1, onCreate: _onCreate,);
  }

  Future<void>_onCreate(Database db, int version) async{
    await db.execute(
      '''
      CREATE TABLE $tbcustomer(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT,
      phone TEXT,
      email TEXT
      )
      '''
    );
    await db.execute(
      '''
      CREATE TABLE $tbproduct(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT,
      price REAL,
      imgUrl TEXT,
      stock INTEGER
      )
      '''
    );
    await db.execute(
      '''
      CREATE TABLE $tborder(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      cusId INTEGER
      date TEXT,
      totalAmount REAL,
      FOREIGN KEY (cusId) REFERENCES $tbcustomer(id)
      )
      '''
    );
    await db.execute(
      '''
      CREATE TABLE $tborder_product(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      orderId INTEGER,
      productId INTEGER,
      qty INTEGER,
      subTotal REAL,
      FOREIGN KEY (orderId) REFERENCES $tborder(id),
      FOREIGN KEY (productId) REFERENCES $tbproduct(id)
      )
      '''
    );
  }

  // Future<void> _onUpgrade(Database db, int oldversion, int newVersion) async{
  //   if(oldversion < 2){
  //   }
  // }

  Future<int> cusSave(CustomerModel c) async{
    final map = c.toMap();
    map.remove('id');
    return await(await database).insert(tbcustomer, map);
  }

  Future<List<CustomerModel>> cusGetAll() async => (await (await database).query(tbcustomer)).map((m)=> CustomerModel.fromMap(m)).toList();

  Future<CustomerModel?> cusGetById(int id) async {
    final maps = await(await database).query(
      tbcustomer,
      where: 'id = ?',
      whereArgs: [id]
    );
    if(maps.isEmpty) return null;
    return CustomerModel.fromMap(maps.first);
  }

  Future<int> cusUpdate(CustomerModel c) async => await(await database).update(
    tbcustomer, 
    c.toMap(),
    where: 'id = ?',
    whereArgs: [c.id]
  );
 
  Future<int> cusDelete(int id) async => await(await database).delete(
    tbcustomer,
    where: 'id = ?',
    whereArgs: [id]
  );

///Product 

  Future<int> productSave(ProductModel p) async{
    final map = p.toMap();
    map.remove('id');
    return await(await database).insert(tbproduct, map);
  }

  Future<List<ProductModel>> productGetAll() async => (await(await database).query(tbproduct)).map((m)=> ProductModel.fromMap(m)).toList();

  Future<ProductModel?> productGetbyId(int id) async{
    final maps = await (await database).query(
      tbproduct,
      where: 'id = ?',
      whereArgs: [id]
    );
    if(maps.isEmpty) return null;
    return ProductModel.fromMap(maps.first);
  }
  
  Future<int> productUpdate(ProductModel p) async => await(await database).update(
    tbproduct,
    p.toMap(),
    where: 'id = ?',
    whereArgs: [p.id]
  );

  Future<int> productDelete(int id) async => await (await database).delete(
    tbproduct,
    where: 'id = ?',
    whereArgs: [id]
  );
}

//Cart

  // Future<int> addtocart(int product_id) async{
  //   final 
  // }