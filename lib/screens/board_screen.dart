import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/task.dart';
import '../providers/app_state.dart';
import '../widgets/task_card.dart';
import '../widgets/task_form_dialog.dart';

class BoardScreen extends StatefulWidget {
  const BoardScreen({super.key});

  @override
  State<BoardScreen> createState() => _BoardScreenState();
}

class _BoardScreenState extends State<BoardScreen> {
  int? _selectedCourseId;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final tasks = _selectedCourseId == null
        ? state.tasks
        : state.tasks.where((t) => t.courseId == _selectedCourseId).toList();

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
            child: Row(
              children: [
                for (final column in BoardColumn.values)
                  Expanded(
                    child: _BoardColumnView(
                      column: column,
                      tasks: tasks.where((t) => t.column == column).toList(),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await showTaskFormDialog(context, courses: state.courses);
          if (result != null) {
            await context.read<AppState>().addTask(result);
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _BoardColumnView extends StatelessWidget {
  final BoardColumn column;
  final List<Task> tasks;

  const _BoardColumnView({required this.column, required this.tasks});

  @override
  Widget build(BuildContext context) {
    return DragTarget<Task>(
      onWillAcceptWithDetails: (details) => details.data.column != column,
      onAcceptWithDetails: (details) {
        context.read<AppState>().moveTask(details.data, column);
      },
      builder: (context, candidateData, rejectedData) {
        final highlighted = candidateData.isNotEmpty;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: highlighted ? Colors.blue.withOpacity(0.08) : Colors.grey.withOpacity(0.06),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: highlighted ? Colors.blue : Colors.grey.shade300,
              width: highlighted ? 2 : 1,
            ),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8),
                child: Text(
                  '${column.label} (${tasks.length})',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(
                child: tasks.isEmpty
                    ? const Padding(
                        padding: EdgeInsets.all(8),
                        child: Text('Tidak ada tugas', style: TextStyle(color: Colors.grey)),
                      )
                    : ListView(
                        children: [
                          for (final task in tasks)
                            LongPressDraggable<Task>(
                              data: task,
                              feedback: Material(
                                elevation: 4,
                                borderRadius: BorderRadius.circular(12),
                                child: SizedBox(
                                  width: 220,
                                  child: TaskCard(task: task, course: context.read<AppState>().courseById(task.courseId)),
                                ),
                              ),
                              childWhenDragging: Opacity(
                                opacity: 0.3,
                                child: _cardFor(context, task),
                              ),
                              child: _cardFor(context, task),
                            ),
                        ],
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _cardFor(BuildContext context, Task task) {
    final state = context.read<AppState>();
    return TaskCard(
      task: task,
      course: state.courseById(task.courseId),
      onTap: () async {
        final result = await showTaskFormDialog(context, courses: state.courses, initial: task);
        if (result != null) {
          await state.updateTask(result);
        }
      },
      onDelete: () => state.deleteTask(task),
    );
  }
}
