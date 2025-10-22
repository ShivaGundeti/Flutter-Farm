import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/pesticide_record.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'pesticide_records.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDatabase,
    );
  }

  Future<void> _createDatabase(Database db, int version) async {
    await db.execute('''
      CREATE TABLE pesticide_records(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        cropName TEXT NOT NULL,
        pesticideName TEXT NOT NULL,
        applicationDate INTEGER NOT NULL,
        quantity REAL NOT NULL,
        unit TEXT NOT NULL,
        area TEXT NOT NULL,
        notes TEXT
      )
    ''');
  }

  Future<int> insertRecord(PesticideRecord record) async {
    final db = await database;
    return await db.insert('pesticide_records', record.toMap());
  }

  Future<List<PesticideRecord>> getRecords() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = 
        await db.query('pesticide_records', orderBy: 'applicationDate DESC');
    return List.generate(maps.length, (i) => PesticideRecord.fromMap(maps[i]));
  }

  Future<int> updateRecord(PesticideRecord record) async {
    final db = await database;
    return await db.update(
      'pesticide_records',
      record.toMap(),
      where: 'id = ?',
      whereArgs: [record.id],
    );
  }

  Future<int> deleteRecord(int id) async {
    final db = await database;
    return await db.delete(
      'pesticide_records',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}