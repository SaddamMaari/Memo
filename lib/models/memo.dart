class Memo {
  final int? id;
  final String title;
  final String content;
  final DateTime createdAt;

  Memo({
    this.id,
    required this.title,
    required this.content,
    required this.createdAt,
  });

  // Convert a Memo object into a Map object
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'createdAt': createdAt.toIso8601String(), // Store DateTime as String
    };
  }

  // Extract a Memo object from a Map object
  factory Memo.fromMap(Map<String, dynamic> map) {
    return Memo(
      id: map['id'] as int?,
      title: map['title'] as String,
      content: map['content'] as String,
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }

  @override
  String toString() {
    return 'Memo{id: $id, title: $title, content: $content, createdAt: $createdAt}';
  }
}


