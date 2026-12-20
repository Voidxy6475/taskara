import 'package:flutter/material.dart';

/// Mengembalikan nama mata kuliah yang diisi, atau null jika dibatalkan.
Future<String?> showCourseFormDialog(
  BuildContext context, {
  String initialName = '',
}) {
  final controller = TextEditingController(text: initialName);
  final formKey = GlobalKey<FormState>();

  return showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(initialName.isEmpty ? 'Tambah Mata Kuliah' : 'Ubah Mata Kuliah'),
      content: Form(
        key: formKey,
        child: TextFormField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Nama mata kuliah'),
          validator: (value) =>
              (value == null || value.trim().isEmpty) ? 'Nama tidak boleh kosong' : null,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: () {
            if (formKey.currentState!.validate()) {
              Navigator.pop(context, controller.text.trim());
            }
          },
          child: const Text('Simpan'),
        ),
      ],
    ),
  );
}
