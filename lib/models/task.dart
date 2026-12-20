/// Tiga kolom tetap pada papan Kanban.
enum BoardColumn { belum, dikerjakan, selesai }

extension BoardColumnX on BoardColumn {
  String get label {
    switch (this) {
      case BoardColumn.belum:
        return 'Belum';
      case BoardColumn.dikerjakan:
        return 'Dikerjakan';
      case BoardColumn.selesai:
        return 'Selesai';
    }
  }

  /// Nilai yang disimpan di database (stabil walau label berubah).
  String get dbValue => name;

  static BoardColumn fromDb(String value) {
    return BoardColumn.values.firstWhere(
      (e) => e.name == value,
      orElse: () => BoardColumn.belum,
    );
  }
}

/// Data tugas kuliah.
class Task {
  final int? id;
  final String title;
  final int courseId;
  final DateTime deadline; // disimpan sebagai tanggal (tanpa jam)
  final int weight; // bobot 1..5
  final String description;
  final BoardColumn column;

  const Task({
    this.id,
    required this.title,
    required this.courseId,
    required this.deadline,
    required this.weight,
    required this.description,
    required this.column,
  });

  Task copyWith({
    int? id,
    String? title,
    int? courseId,
    DateTime? deadline,
    int? weight,
    String? description,
    BoardColumn? column,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      courseId: courseId ?? this.courseId,
      deadline: deadline ?? this.deadline,
      weight: weight ?? this.weight,
      description: description ?? this.description,
      column: column ?? this.column,
    );
  }

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'title': title,
        'courseId': courseId,
        'deadline': deadline.toIso8601String(),
        'weight': weight,
        'description': description,
        'boardColumn': column.dbValue,
      };

  factory Task.fromMap(Map<String, dynamic> map) => Task(
        id: map['id'] as int?,
        title: map['title'] as String,
        courseId: map['courseId'] as int,
        deadline: DateTime.parse(map['deadline'] as String),
        weight: map['weight'] as int,
        description: map['description'] as String? ?? '',
        column: BoardColumnX.fromDb(map['boardColumn'] as String),
      );
}
