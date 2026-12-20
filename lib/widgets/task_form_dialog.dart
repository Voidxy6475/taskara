import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/course.dart';
import '../models/task.dart';

/// Menampilkan form tambah/ubah tugas. Mengembalikan [Task] baru (tanpa id
/// jika tambah, dengan id yang sama jika ubah), atau null jika dibatalkan.
Future<Task?> showTaskFormDialog(
  BuildContext context, {
  required List<Course> courses,
  Task? initial,
  BoardColumn initialColumn = BoardColumn.belum,
}) {
  final formKey = GlobalKey<FormState>();
  final titleController = TextEditingController(text: initial?.title ?? '');
  final descController = TextEditingController(text: initial?.description ?? '');
  int? courseId = initial?.courseId ?? (courses.isNotEmpty ? courses.first.id : null);
  int weight = initial?.weight ?? 1;
  DateTime deadline = initial?.deadline ?? DateTime.now();
  BoardColumn column = initial?.column ?? initialColumn;

  if (courses.isEmpty) {
    return showDialog<Task>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Belum ada mata kuliah'),
        content: const Text('Tambahkan mata kuliah terlebih dahulu sebelum membuat tugas.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Oke')),
        ],
      ),
    );
  }

  return showDialog<Task>(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setState) => AlertDialog(
        title: Text(initial == null ? 'Tambah Tugas' : 'Ubah Tugas'),
        content: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: 'Judul tugas'),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Judul wajib diisi' : null,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<int?>(
                  value: courseId,
                  decoration: const InputDecoration(labelText: 'Mata kuliah'),
                  items: [
                    for (final c in courses)
                      DropdownMenuItem<int?>(value: c.id, child: Text(c.name)),
                  ],
                  onChanged: (v) => setState(() => courseId = v),
                ),
                const SizedBox(height: 12),
                InkWell(
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: deadline,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) setState(() => deadline = picked);
                  },
                  child: InputDecorator(
                    decoration: const InputDecoration(labelText: 'Deadline'),
                    child: Text(DateFormat('d MMM yyyy').format(deadline)),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<int>(
                  value: weight,
                  decoration: const InputDecoration(labelText: 'Bobot (1-5)'),
                  items: [
                    for (var i = 1; i <= 5; i++) DropdownMenuItem(value: i, child: Text('$i')),
                  ],
                  onChanged: (v) => setState(() => weight = v ?? 1),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<BoardColumn>(
                  value: column,
                  decoration: const InputDecoration(labelText: 'Kolom'),
                  items: [
                    for (final c in BoardColumn.values)
                      DropdownMenuItem(value: c, child: Text(c.label)),
                  ],
                  onChanged: (v) => setState(() => column = v ?? BoardColumn.belum),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: descController,
                  decoration: const InputDecoration(labelText: 'Deskripsi'),
                  maxLines: 3,
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          FilledButton(
            onPressed: () {
              if (!formKey.currentState!.validate()) return;
              if (courseId == null) return;
              Navigator.pop(
                context,
                Task(
                  id: initial?.id,
                  title: titleController.text.trim(),
                  courseId: courseId!,
                  deadline: DateTime(deadline.year, deadline.month, deadline.day),
                  weight: weight,
                  description: descController.text.trim(),
                  column: column,
                ),
              );
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    ),
  );
}
