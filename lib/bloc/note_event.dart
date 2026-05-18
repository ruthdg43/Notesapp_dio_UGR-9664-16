import 'package:equatable/equatable.dart';

abstract class NoteEvent extends Equatable {
  const NoteEvent();

  @override
  List<Object?> get props => [];
}

class FetchNotesEvent extends NoteEvent {
  const FetchNotesEvent();
}

class CreateNoteEvent extends NoteEvent {
  final String title;
  final String body;

  const CreateNoteEvent({required this.title, required this.body});

  @override
  List<Object?> get props => [title, body];
}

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

class DeleteNoteEvent extends NoteEvent {
  final int id;

  const DeleteNoteEvent(this.id);

  @override
  List<Object?> get props => [id];
}
