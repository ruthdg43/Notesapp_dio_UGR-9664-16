// Note Events - Defines all possible actions/events that can happen in the app
// Events are triggered by the UI (user interactions)
// The BLoC then processes these events and emits new states

part of 'note_bloc.dart';

// Base class for all note-related events
// This is optional but helps organize the event hierarchy
abstract class NoteEvent extends Equatable {
  const NoteEvent();

  @override
  List<Object?> get props => [];
}

// Event: User wants to fetch all notes from the API
// Triggered when app starts or user pulls to refresh
class FetchNotesEvent extends NoteEvent {
  const FetchNotesEvent();
}

// Event: User wants to create a new note
// Parameters: title and body of the note
class CreateNoteEvent extends NoteEvent {
  final String title;
  final String body;

  const CreateNoteEvent({
    required this.title,
    required this.body,
  });

  // Equatable uses props to compare objects
  // This helps determine if two events are equal
  @override
  List<Object?> get props => [title, body];
}

// Event: User wants to update an existing note
// Parameters: note ID, new title, and new body
class UpdateNoteEvent extends NoteEvent {
  final int id;
  final String title;
  final String body;

  const UpdateNoteEvent({
    required this.id,
    required this.title,
    required this.body,
  });

  @override
  List<Object?> get props => [id, title, body];
}

// Event: User wants to delete a note
// Parameter: ID of the note to delete
class DeleteNoteEvent extends NoteEvent {
  final int id;

  const DeleteNoteEvent(this.id);

  @override
  List<Object?> get props => [id];
}
