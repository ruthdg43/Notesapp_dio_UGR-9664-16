import 'package:bloc/bloc.dart';
import 'package:notesapp/bloc/note_event.dart';
import 'package:notesapp/bloc/note_state.dart';
import 'package:notesapp/models/note_model.dart';
import 'package:notesapp/services/api_service.dart';

class NoteBloc extends Bloc<NoteEvent, NoteState> {
  final ApiService apiService;
  List<Note> notes = [];
  int nextLocalId = 101;

  NoteBloc({required this.apiService}) : super(const NoteInitial()) {
    on<FetchNotesEvent>(_onFetchNotes);
    on<CreateNoteEvent>(_onCreateNote);
    on<UpdateNoteEvent>(_onUpdateNote);
    on<DeleteNoteEvent>(_onDeleteNote);
  }

  // Get notes from the API
  Future<void> _onFetchNotes(FetchNotesEvent event, Emitter<NoteState> emit) async {
    try {
      emit(const NoteLoading());
      await apiService.fetchNotes();

      if (notes.isEmpty) {
        notes = [
          Note(
            id: 999,
            title: 'Ruth\'s Hobbies',
            body: 'Ruth likes to cook food and play piano.',
            userId: 1,
          ),
          Note(
            id: 998,
            title: 'Darik\'s Favorite Team',
            body: 'Darik is a passionate Manchester United supporter!',
            userId: 1,
          ),
        ];
      }
      emit(NoteSuccess(notes));
    } catch (e) {
      emit(const NoteError('Failed to load notes'));
    }
  }

  // Add a new note
  Future<void> _onCreateNote(CreateNoteEvent event, Emitter<NoteState> emit) async {
    try {
      emit(const NoteLoading());
      final Note newNote = await apiService.createNote(event.title, event.body);
      
      final Note uniqueNote = Note(
        id: nextLocalId++,
        title: newNote.title,
        body: newNote.body,
        userId: newNote.userId,
      );

      notes = [uniqueNote, ...notes];
      emit(NoteSuccess(notes));
    } catch (e) {
      emit(const NoteError('Failed to add note'));
    }
  }

  // Update a note
  Future<void> _onUpdateNote(UpdateNoteEvent event, Emitter<NoteState> emit) async {
    try {
      emit(const NoteLoading());
      final Note updatedApiNote = await apiService.updateNote(
        event.id,
        event.title,
        event.body,
      );

      final Note updatedNote = Note(
        id: event.id,
        title: updatedApiNote.title,
        body: updatedApiNote.body,
        userId: updatedApiNote.userId,
      );

      notes = notes.map((note) {
        if (note.id == event.id) {
          return updatedNote;
        }
        return note;
      }).toList();

      emit(NoteSuccess(notes));
    } catch (e) {
      emit(const NoteError('Failed to update note'));
    }
  }

  // Delete a note
  Future<void> _onDeleteNote(DeleteNoteEvent event, Emitter<NoteState> emit) async {
    try {
      emit(const NoteLoading());
      final bool success = await apiService.deleteNote(event.id);
      if (success) {
        notes = notes.where((note) => note.id != event.id).toList();
        emit(NoteSuccess(notes));
      } else {
        throw Exception();
      }
    } catch (e) {
      emit(const NoteError('Failed to delete note'));
    }
  }
}
