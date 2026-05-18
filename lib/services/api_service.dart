import 'package:dio/dio.dart';
import 'package:notesapp/models/note_model.dart';

class ApiService {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://jsonplaceholder.typicode.com',
    ),
  );

  Future<List<Note>> fetchNotes() async {
    try {
      final response = await dio.get('/posts');
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => Note.fromJson(json)).toList();
      }
      throw Exception();
    } catch (e) {
      throw Exception('Failed to load notes');
    }
  }

  Future<Note> createNote(String title, String body) async {
    try {
      final response = await dio.post(
        '/posts',
        data: {
          'title': title,
          'body': body,
          'userId': 1,
        },
      );
      if (response.statusCode == 201) {
        return Note.fromJson(response.data);
      }
      throw Exception();
    } catch (e) {
      throw Exception('Failed to add note');
    }
  }

  Future<Note> updateNote(int id, String title, String body) async {
    if (id > 100) {
      return Note(id: id, title: title, body: body, userId: 1);
    }
    
    try {
      final response = await dio.put(
        '/posts/$id',
        data: {
          'id': id,
          'title': title,
          'body': body,
          'userId': 1,
        },
      );
      if (response.statusCode == 200) {
        return Note.fromJson(response.data);
      }
      throw Exception();
    } catch (e) {
      throw Exception('Failed to update note');
    }
  }

  Future<bool> deleteNote(int id) async {
    if (id > 100) {
      return true;
    }
    
    try {
      final response = await dio.delete('/posts/$id');
      if (response.statusCode == 200) {
        return true;
      }
      return false;
    } catch (e) {
      throw Exception('Failed to delete note');
    }
  }
}
