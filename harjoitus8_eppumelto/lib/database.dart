import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class Person {
  final int id;
  final String name;

  Person({required this.id, required this.name});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
    };
  }

  factory Person.fromMap(Map<String, dynamic> map) {
    return Person(
      id: map['id'],
      name: map['name'],
    );
  }
}

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB("people.db");
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE persons (
        id INTEGER PRIMARY KEY,
        name TEXT
      );
    ''');

    await db.insert('persons', Person(id: 4534, name: "Max").toMap());
    await db.insert('persons', Person(id: 4566, name: "Lumiene").toMap());
    await db.insert('persons', Person(id: 3232, name: "Robin").toMap());
  }

  Future<List<Person>> getPeople() async {
    final db = await instance.database;
    final result = await db.query('persons');
    return result.map((e) => Person.fromMap(e)).toList();
  }
}
