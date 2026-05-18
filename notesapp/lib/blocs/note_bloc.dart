// Note BLoC - Handles all business logic for notes
// BLoC = Business Logic Component
// This file is the heart of the state management
// It listens to events and emits states based on the current state and event

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:notesapp/models/note_model.dart';
import 'package:notesapp/services/api_service.dart';

part 'note_event.dart';
part 'note_state.dart';

class NoteBloc extends Bloc<NoteEvent, NoteState> {
  // Instance of ApiService to make API calls
  final ApiService apiService;

  // List to store notes in memory (for local state)
  List<Note> _notes = [];

  // Constructor
  NoteBloc({required this.apiService}) : super(const NoteInitial()) {
    // Register event handlers
    // When FetchNotesEvent is added, call _onFetchNotes method
    on<FetchNotesEvent>(_onFetchNotes);
    on<CreateNoteEvent>(_onCreateNote);
    on<UpdateNoteEvent>(_onUpdateNote);
    on<DeleteNoteEvent>(_onDeleteNote);
  }

  // Handler for FetchNotesEvent
  // This method is called when the app needs to load notes from the API
  Future<void> _onFetchNotes(
    FetchNotesEvent event,
    Emitter<NoteState> emit,
  ) async {
    try {
      // Emit loading state - UI will show loading indicator
      emit(const NoteLoading());

      // Call API service to fetch notes
      final notes = await apiService.fetchNotes();

      // Store notes in memory for later use
      _notes = notes;

      // Emit success state with the notes - UI will display them
      emit(NoteSuccess(notes));
    } catch (e) {
      // If an error occurs, emit error state with the error message
      // UI will display the error message to the user
      emit(NoteError('Failed to fetch notes: $e'));
    }
  }

  // Handler for CreateNoteEvent
  // This method is called when user creates a new note
  Future<void> _onCreateNote(
    CreateNoteEvent event,
    Emitter<NoteState> emit,
  ) async {
    try {
      emit(const NoteLoading());

      // Call API service to create the note
      final newNote = await apiService.createNote(
        title: event.title,
        body: event.body,
      );

      // Add the new note to our local list
      _notes = [newNote, ..._notes];

      // Emit success state with updated notes list
      emit(NoteSuccess(_notes));
    } catch (e) {
      emit(NoteError('Failed to create note: $e'));
      Future.delayed(const Duration(seconds: 2), () {
        emit(NoteSuccess(_notes));
      });
    }
  }

  // Handler for UpdateNoteEvent
  // This method is called when user updates a note
  Future<void> _onUpdateNote(
    UpdateNoteEvent event,
    Emitter<NoteState> emit,
  ) async {
    try {
      emit(const NoteLoading());

      final updatedNote = await apiService.updateNote(
        id: event.id,
        title: event.title,
        body: event.body,
      );

      _notes = _notes.map((note) {
        if (note.id == event.id) {
          return updatedNote;
        }
        return note;
      }).toList();

      emit(NoteSuccess(_notes));
    } catch (e) {
      emit(NoteError('Failed to update note: $e'));
      Future.delayed(const Duration(seconds: 2), () {
        emit(NoteSuccess(_notes));
      });
    }
  }

  // Handler for DeleteNoteEvent
  // This method is called when user deletes a note
  Future<void> _onDeleteNote(
    DeleteNoteEvent event,
    Emitter<NoteState> emit,
  ) async {
    try {
      emit(const NoteLoading());

      final success = await apiService.deleteNote(event.id);

      if (success) {
        _notes = _notes.where((note) => note.id != event.id).toList();
        emit(NoteSuccess(_notes));
      } else {
        throw Exception('Failed to delete note');
      }
    } catch (e) {
      emit(NoteError('Failed to delete note: $e'));
      Future.delayed(const Duration(seconds: 2), () {
        emit(NoteSuccess(_notes));
      });
    }
  }
}
