class Note {
  final String id;
  final String content;
  final bool liked;
  final DateTime updatedAt;

  Note({
    required this.id,
    required this.content,
    required this.liked,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'content': content,
    'liked': liked,
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory Note.fromJson(Map<String, dynamic> json) => Note(
    id: json['id'],
    content: json['content'],
    liked: json['liked'],
    updatedAt: DateTime.parse(json['updatedAt']),
  );
}
