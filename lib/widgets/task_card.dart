import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/course.dart';
import '../models/task.dart';

final _dateFmt = DateFormat('d MMM yyyy', 'id_ID');

bool isTaskLate(Task task, {DateTime? now}) {
  if (task.column == BoardColumn.selesai) return false;
  final today = DateTime.now();
  final t = now ?? DateTime(today.year, today.month, today.day);
  final deadline = DateTime(task.deadline.year, task.deadline.month, task.deadline.day);
  return deadline.isBefore(t);
}

class TaskCard extends StatelessWidget {
  final Task task;
  final Course? course;
  final double? score; // null = tidak ditampilkan (mis. di papan)
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  const TaskCard({
    super.key,
    required this.task,
    required this.course,
    this.score,
    this.onTap,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final late = isTaskLate(task);
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      task.title,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                  ),
                  if (onDelete != null)
                    IconButton(
                      icon: const Icon(Icons.delete_outline, size: 20),
                      onPressed: onDelete,
                      visualDensity: VisualDensity.compact,
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Text(course?.name ?? '(mata kuliah dihapus)',
                  style: TextStyle(color: Colors.grey.shade700, fontSize: 12)),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  _chip('Deadline: ${_dateFmt.format(task.deadline)}'),
                  _chip('Bobot ${task.weight}'),
                  if (score != null) _chip('Skor ${score!.toStringAsFixed(2)}'),
                  if (late)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.red.shade600,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Text('Terlambat',
                          style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                    ),
                ],
              ),
              if (task.description.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(task.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _chip(String text) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(text, style: const TextStyle(fontSize: 11)),
      );
}
