import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/task.dart';


class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper.init();
  static Database? db;
  DatabaseHelper.init();

  Future<Database> get database async{
    if(db !=null) return db!;
    db = await initDB('tasks.db');
    return db!;
  }

  Future<Database> initDB(String filePath) async{
    final dbPath = await getDatabasesPath();//getDatabasesPath(); build-in method in path package
    final path = join(dbPath,filePath);
    return await openDatabase(path, version: 1, onCreate: createDB);
  }

  Future createDB(Database db, int version) async {
    await db.execute(
      '''
        CREATE TABLE tasks(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          title TEXT NOT NULL,
          description TEXT NOT NULL
        )
      '''
    );
  }

  Future<int> insertTask(Task task) async{
    final db = await instance.database;
    return await db.insert('tasks', task.toMap());
  }

  Future<List<Task>> getTasks() async{
    final db = await instance.database;
    final result = await db.query('tasks');
    return result.map((e)=> Task.fromMap(e)).toList();
  }

  
}

