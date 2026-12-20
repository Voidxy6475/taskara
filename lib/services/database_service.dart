import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/course.dart';
import '../models/task.dart';

/// Lapisan penyimpanan lokal (SQLite) untuk mata kuliah dan tugas.
/// Semua data disimpan di perangkat, jadi tetap ada setelah aplikasi ditutup.
class DatabaseService {
  DatabaseService._internal();
  static final DatabaseService instance = DatabaseService._internal();

  Database? _db;

  Future<Database> get database async {
    _db ??= await _open();
    return _db!;
  }

  Future<Database> _open() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'taskara.db');
    return openDatabase(
      path,
      version: 1,
      onConfigure: (db) => db.execute('PRAGMA foreign_keys = ON'),
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE courses (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL
          )
        ''');
        await db.execute('''
          CREATE TABLE tasks (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            courseId INTEGER NOT NULL,
            deadline TEXT NOT NULL,
            weight INTEGER NOT NULL,
            description TEXT NOT NULL DEFAULT '',
            boardColumn TEXT NOT NULL,
            FOREIGN KEY (courseId) REFERENCES courses (id) ON DELETE CASCADE
          )
        ''');
      },
    );
  }

  // ---------- Mata kuliah ----------

  Future<List<Course>> getCourses() async {
    final db = await database;
    final rows = await db.query('courses', orderBy: 'name ASC');
    return rows.map(Course.fromMap).toList();
  }

  Future<Course> insertCourse(Course course) async {
    final db = await database;
    final id = await db.insert('courses', course.toMap());
    return course.copyWith(id: id);
  }

  Future<void> updateCourse(Course course) async {
    final db = await database;
    await db.update('courses', course.toMap(),
        where: 'id = ?', whereArgs: [course.id]);
  }

  /// Menghapus mata kuliah beserta seluruh tugas di dalamnya (cascade).
  Future<void> deleteCourse(int id) async {
    final db = await database;
    await db.delete('courses', where: 'id = ?', whereArgs: [id]);
  }

  // ---------- Tugas ----------

  Future<List<Task>> getTasks() async {
    final db = await database;
    final rows = await db.query('tasks', orderBy: 'deadline ASC');
    return rows.map(Task.fromMap).toList();
  }

  Future<Task> insertTask(Task task) async {
    final db = await database;
    final id = await db.insert('tasks', task.toMap());
    return task.copyWith(id: id);
  }

  Future<void> updateTask(Task task) async {
    final db = await database;
    await db
        .update('tasks', task.toMap(), where: 'id = ?', whereArgs: [task.id]);
  }

  Future<void> deleteTask(int id) async {
    final db = await database;
    await db.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }
}
