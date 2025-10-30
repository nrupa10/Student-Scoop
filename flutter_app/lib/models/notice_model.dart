class Notice {
  final String id;
  final String title;
  final String content;
  final String category;
  final String department;
  final bool important;
  final DateTime? expiryDate;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Author author;

  Notice({
    required this.id,
    required this.title,
    required this.content,
    required this.category,
    required this.department,
    required this.important,
    this.expiryDate,
    required this.createdAt,
    required this.updatedAt,
    required this.author,
  });

  factory Notice.fromJson(Map<String, dynamic> json) {
    return Notice(
      id: json['_id'] ?? '',
      title: json['title'] ?? '',
      content: json['content'] ?? '',
      category: json['category'] ?? '',
      department: json['department'] ?? '',
      important: json['important'] ?? false,
      expiryDate: json['expiryDate'] != null ? DateTime.parse(json['expiryDate']) : null,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      author: Author.fromJson(json['author'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'content': content,
      'category': category,
      'important': important,
      'expiryDate': expiryDate?.toIso8601String(),
    };
  }
}

class Author {
  final String id;
  final String name;
  final String? staffId;

  Author({
    required this.id,
    required this.name,
    this.staffId,
  });

  factory Author.fromJson(Map<String, dynamic> json) {
    return Author(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      staffId: json['staffId'],
    );
  }
}