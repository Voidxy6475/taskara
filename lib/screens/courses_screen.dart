import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_state.dart';
import '../widgets/course_form_dialog.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final courses = state.courses;

    return Scaffold(
      body: courses.isEmpty
          ? const Center(child: Text('Belum ada mata kuliah. Tambahkan dengan tombol +'))
          : ListView.separated(
              padding: const EdgeInsets.all(8),
              itemCount: courses.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final course = courses[index];
                final taskCount = state.tasks.where((t) => t.courseId == course.id).length;
                return ListTile(
                  title: Text(course.name),
                  subtitle: Text('$taskCount tugas'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit_outlined),
                        onPressed: () async {
                          final name = await showCourseFormDialog(context, initialName: course.name);
                          if (name != null) {
                            await context.read<AppState>().renameCourse(course, name);
                          }
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () async {
                          final confirmed = await showDialog<bool>(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text('Hapus mata kuliah?'),
                              content: Text(
                                  'Menghapus "${course.name}" juga akan menghapus semua tugas di dalamnya.'),
                              actions: [
                                TextButton(
                                    onPressed: () => Navigator.pop(context, false),
                                    child: const Text('Batal')),
                                FilledButton(
                                    onPressed: () => Navigator.pop(context, true),
                                    child: const Text('Hapus')),
                              ],
                            ),
                          );
                          if (confirmed == true) {
                            await context.read<AppState>().deleteCourse(course);
                          }
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final name = await showCourseFormDialog(context);
          if (name != null) {
            await context.read<AppState>().addCourse(name);
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
