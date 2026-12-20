import 'package:flutter/foundation.dart';

import '../models/course.dart';
import '../models/task.dart';
import '../services/database_service.dart';

class AppState extends ChangeNotifier {
  final DatabaseService _db = DatabaseService.instance;

  List<Course> _courses = [];
  List<Task> _tasks = [];
  bool _loading = true;

  List<Course> get courses => List.unmodifiable(_courses);
  List<Task> get tasks => List.unmodifiable(_tasks);
  bool get isLoading => _loading;

  Future<void> load() async {
    _courses = await _db.getCourses();
    _tasks = await _db.getTasks();
    _loading = false;
    notifyListeners();
  }

  Course? courseById(int id) {
    for (final c in _courses) {
      if (c.id == id) return c;
    }
    return null;
  }

  // ---------- Mata kuliah ----------

  Future<void> addCourse(String name) async {
    final created = await _db.insertCourse(Course(name: name));
    _courses = [..._courses, created]..sort((a, b) => a.name.compareTo(b.name));
    notifyListeners();
  }

  Future<void> renameCourse(Course course, String newName) async {
    final updated = course.copyWith(name: newName);
    await _db.updateCourse(updated);
    _courses = [
      for (final c in _courses) c.id == course.id ? updated : c,
    ]..sort((a, b) => a.name.compareTo(b.name));
    notifyListeners();
  }

  /// Menghapus mata kuliah; tugas di dalamnya ikut terhapus (cascade).
  Future<void> deleteCourse(Course course) async {
    await _db.deleteCourse(course.id!);
    _courses = _courses.where((c) => c.id != course.id).toList();
    _tasks = _tasks.where((t) => t.courseId != course.id).toList();
    notifyListeners();
  }

  // ---------- Tugas ----------

  Future<void> addTask(Task task) async {
    final created = await _db.insertTask(task);
    _tasks = [..._tasks, created];
    notifyListeners();
  }

  Future<void> updateTask(Task task) async {
    await _db.updateTask(task);
    _tasks = [
      for (final t in _tasks) t.id == task.id ? task : t,
    ];
    notifyListeners();
  }

  Future<void> deleteTask(Task task) async {
    await _db.deleteTask(task.id!);
    _tasks = _tasks.where((t) => t.id != task.id).toList();
    notifyListeners();
  }

  /// Memindahkan kartu tugas ke kolom lain (drag & drop maupun tombol).
  Future<void> moveTask(Task task, BoardColumn newColumn) async {
    if (task.column == newColumn) return;
    await updateTask(task.copyWith(column: newColumn));
  }
}
