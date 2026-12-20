import '../models/task.dart';

/// Satu baris pada daftar prioritas: tugas + hasil perhitungannya.
class TaskPriority {
  final Task task;
  final bool isLate; // true jika melewati deadline & belum selesai
  final int daysRemaining; // sisa hari yang dipakai untuk rumus skor
  final double score; // bobot / sisaHari, dibulatkan 2 desimal

  const TaskPriority({
    required this.task,
    required this.isLate,
    required this.daysRemaining,
    required this.score,
  });
}

DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

/// Membangun daftar prioritas sesuai aturan bisnis:
/// - Tugas di kolom Selesai tidak masuk daftar.
/// - skor = bobot / sisaHari, dibulatkan 2 angka di belakang koma.
///   Jika deadline hari ini, sisaHari dihitung 1.
/// - Tugas yang melewati deadline & belum selesai -> status Terlambat,
///   selalu di paling atas daftar (di atas semua tugas dengan skor apa pun).
/// - Jika skor sama, tugas dengan deadline lebih dekat (lebih cepat) di atas.
/// - Di antara tugas Terlambat, yang paling lama terlambat (deadline paling
///   lampau) ditempatkan paling atas karena paling mendesak.
List<TaskPriority> buildPriorityList(List<Task> tasks, {DateTime? now}) {
  final today = _dateOnly(now ?? DateTime.now());

  final items = tasks
      .where((t) => t.column != BoardColumn.selesai)
      .map((t) {
    final deadline = _dateOnly(t.deadline);
    final diffDays = deadline.difference(today).inDays;
    final isLate = diffDays < 0;
    final daysRemaining = diffDays <= 0 ? 1 : diffDays;
    final rawScore = t.weight / daysRemaining;
    final score = double.parse(rawScore.toStringAsFixed(2));
    return TaskPriority(
      task: t,
      isLate: isLate,
      daysRemaining: daysRemaining,
      score: score,
    );
  }).toList();

  items.sort((a, b) {
    if (a.isLate != b.isLate) {
      return a.isLate ? -1 : 1; // terlambat selalu di atas
    }
    if (a.isLate && b.isLate) {
      // paling lama terlambat (deadline paling awal) di atas
      return a.task.deadline.compareTo(b.task.deadline);
    }
    final byScore = b.score.compareTo(a.score); // skor tertinggi di atas
    if (byScore != 0) return byScore;
    return a.task.deadline.compareTo(b.task.deadline); // deadline lebih dekat di atas
  });

  return items;
}
