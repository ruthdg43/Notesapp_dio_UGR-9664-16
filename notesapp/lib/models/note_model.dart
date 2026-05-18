// Note Model - Represents a single note in the app
// This model is used to convert JSON data from the API into Dart objects

class Note {
  // Unique identifier for the note (from API)
  final int id;
  
  // Title of the note
  final String title;
  
  // Content/body of the note
  final String body;

  // User ID (from API - which user owns this note)
  final int userId;

  // Constructor - creates a new Note instance
  Note({
    required this.id,
    required this.title,
    required this.body,
    required this.userId,
  });

  // Factory constructor - converts JSON (from API) into a Note object
  // This is called when we receive data from JSONPlaceholder API
  factory Note.fromJson(Map<String, dynamic> json) {
    return Note(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      body: json['body'] ?? '',
      userId: json['userId'] ?? 0,
    );
  }

  // Converts Note object back to JSON (to send to API)
  // This is used when creating or updating a note
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'userId': userId,
    };
  }

  Note copyWith({
    int? id,
    String? title,
    String? body,
    int? userId,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      userId: userId ?? this.userId,
    );
  }
}
