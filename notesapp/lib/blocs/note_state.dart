// Note States - Defines all possible states of the notes list
// States represent different UI conditions (loading, success, error, etc.)
// The UI listens to these states and updates accordingly

part of 'note_bloc.dart';

// Base class for all note-related states
abstract class NoteState extends Equatable {
  const NoteState();

  @override
  List<Object?> get props => [];
}

// Initial State - The app's initial state (before any data is loaded)
// UI typically shows a loading indicator or empty screen in this state
class NoteInitial extends NoteState {
  const NoteInitial();
}

// Loading State - Data is being fetched from the API
// UI shows a CircularProgressIndicator while in this state
class NoteLoading extends NoteState {
  const NoteLoading();
}

// Success State - Data has been successfully loaded
// Contains the list of notes to display
// UI shows the list of notes when in this state
class NoteSuccess extends NoteState {
  // List of notes fetched from the API
  final List<Note> notes;

  const NoteSuccess(this.notes);

  @override
  List<Object?> get props => [notes];
}

// Error State - An error occurred while loading data
// Contains an error message to display to the user
// UI shows an error message and a retry button when in this state
class NoteError extends NoteState {
  // Error message to display
  final String message;

  const NoteError(this.message);

  @override
  List<Object?> get props => [message];
}
