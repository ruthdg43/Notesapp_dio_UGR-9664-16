// API Service - Handles all HTTP requests to JSONPlaceholder API
// This file contains all the logic for communicating with the server
// Keeps API logic separate from UI logic (Clean Architecture)

import 'package:dio/dio.dart';
import 'package:notesapp/models/note_model.dart';

class ApiService {
  // Base URL for JSONPlaceholder API
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  
  // Dio instance for making HTTP requests
  final Dio _dio;

  // Constructor - initializes Dio with base URL and timeout
  ApiService({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: baseUrl,
                connectTimeout: const Duration(seconds: 10),
                receiveTimeout: const Duration(seconds: 10),
              ),
            );

  // GET - Fetch all notes from the API
  // Returns a list of Note objects
  // Throws an exception if the request fails
  Future<List<Note>> fetchNotes() async {
    try {
      final response = await _dio.get('/posts');

      if (response.statusCode == 200) {
        final data = response.data as List<dynamic>;
        return data
            .map((item) => Note.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Failed to fetch notes. Status: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      throw Exception('Error fetching notes: $e');
    }
  }

  // POST - Create a new note
  // Takes title and body as parameters
  // Returns the created Note object
  Future<Note> createNote({
    required String title,
    required String body,
  }) async {
    try {
      // Prepare the data to send to the API
      // JSONPlaceholder uses userId 1 for demo purposes
      final noteData = {
        'title': title,
        'body': body,
        'userId': 1, // Demo user ID
      };

      // Make POST request to /posts endpoint
      final response = await _dio.post(
        '/posts',
        data: noteData,
      );

      // Check if request was successful
      if (response.statusCode == 201) {
        // Convert response to Note object and return
        return Note.fromJson(response.data);
      } else {
        throw Exception('Failed to create note. Status: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      throw Exception('Error creating note: $e');
    }
  }

  // PUT - Update an existing note
  // Takes note ID, title, and body
  // Returns the updated Note object
  Future<Note> updateNote({
    required int id,
    required String title,
    required String body,
  }) async {
    try {
      // Prepare the updated data
      final noteData = {
        'id': id,
        'title': title,
        'body': body,
        'userId': 1,
      };

      // Make PUT request to /posts/{id} endpoint
      final response = await _dio.put(
        '/posts/$id',
        data: noteData,
      );

      // Check if request was successful
      if (response.statusCode == 200) {
        // Convert response to Note object and return
        return Note.fromJson(response.data);
      } else {
        throw Exception('Failed to update note. Status: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      throw Exception('Error updating note: $e');
    }
  }

  // DELETE - Delete a note
  // Takes the note ID to delete
  // Returns true if deletion was successful
  Future<bool> deleteNote(int id) async {
    try {
      // Make DELETE request to /posts/{id} endpoint
      final response = await _dio.delete('/posts/$id');

      // JSONPlaceholder returns status 200 for successful delete
      if (response.statusCode == 200) {
        return true;
      } else {
        throw Exception('Failed to delete note. Status: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      throw Exception('Error deleting note: $e');
    }
  }
}
