import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_state.dart';
import '../services/priority_calculator.dart';
import '../widgets/task_card.dart';

class PriorityScreen extends StatefulWidget {
  const PriorityScreen({super.key});

  @override
  State<PriorityScreen> createState() => _PriorityScreenState();
}

class _PriorityScreenState extends State<PriorityScreen> {
  int? _selectedCourseId; // null = semua mata kuliah

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final tasks = _selectedCourseId == null
        ? state.tasks
        : state.tasks.where((t) => t.courseId == _selectedCourseId).toList();
    final priorities = buildPriorityList(tasks);

    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: DropdownButtonFormField<int?>(
              value: _selectedCourseId,
              decoration: const InputDecoration(
                labelText: 'Filter mata kuliah',
                border: OutlineInputBorder(),
                isDense: true,
              ),
              items: [
                const DropdownMenuItem<int?>(value: null, child: Text('Semua mata kuliah')),
                for (final c in state.courses) DropdownMenuItem<int?>(value: c.id, child: Text(c.name)),
              ],
              onChanged: (v) => setState(() => _selectedCourseId = v),
            ),
          ),
          Expanded(
            child: priorities.isEmpty
                ? const Center(child: Text('Tidak ada tugas yang belum selesai'))
                : ListView.builder(
                    itemCount: priorities.length,
                    itemBuilder: (context, index) {
                      final p = priorities[index];
                      return TaskCard(
                        task: p.task,
                        course: state.courseById(p.task.courseId),
                        score: p.score,
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
