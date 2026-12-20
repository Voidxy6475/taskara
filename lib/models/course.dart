/// Data mata kuliah.
class Course {
  final int? id;
  final String name;

  const Course({this.id, required this.name});

  Course copyWith({int? id, String? name}) {
    return Course(id: id ?? this.id, name: name ?? this.name);
  }

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'name': name,
      };

  factory Course.fromMap(Map<String, dynamic> map) => Course(
        id: map['id'] as int?,
        name: map['name'] as String,
      );
}
