// Home Screen - The main page you see when you open the app
// Shows all your notes in a nice list

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notesapp/blocs/note_bloc.dart';
import 'package:notesapp/screens/add_note_screen.dart';
import 'package:notesapp/screens/edit_note_screen.dart';
import 'package:notesapp/widgets/note_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // When the app first opens, fetch all notes from the API
    // This happens automatically before the UI even shows
    context.read<NoteBloc>().add(const FetchNotesEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Simple Notes App',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        backgroundColor: const Color(0xFF1976D2), // Blue color
        elevation: 0,
        centerTitle: true,
      ),
      body: RefreshIndicator(
        // Allows user to pull down to refresh the list
        onRefresh: () async {
          // Trigger fetch notes event when user pulls to refresh
          context.read<NoteBloc>().add(const FetchNotesEvent());
          // Wait a bit for the loading to finish
          await Future.delayed(const Duration(seconds: 1));
        },
        child: BlocBuilder<NoteBloc, NoteState>(
          builder: (context, state) {
            // Show different UI based on the current state
            if (state is NoteLoading) {
              // Show loading indicator while fetching data
              return const Center(
                child: CircularProgressIndicator(
                  color: Color(0xFF1976D2),
                ),
              );
            } else if (state is NoteSuccess) {
              // Show list of notes if data loaded successfully
              if (state.notes.isEmpty) {
                // Show empty state if there are no notes
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Empty state icon
                      Icon(
                        Icons.note_outlined,
                        size: 80,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(height: 16),
                      // Empty state message
                      Text(
                        'No notes yet',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Tap + to create your first note',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                );
              }

              // Show list of notes
              return ListView.builder(
                itemCount: state.notes.length,
                itemBuilder: (context, index) {
                  final note = state.notes[index];

                  return NoteCard(
                    note: note,
                    // When edit button is tapped, navigate to edit screen
                    onEdit: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => EditNoteScreen(note: note),
                        ),
                      );
                    },
                    // When delete button is tapped, show confirmation dialog
                    onDelete: () {
                      _showDeleteConfirmation(context, note.id);
                    },
                  );
                },
              );
            } else if (state is NoteError) {
              // Show error message if something went wrong
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Error icon
                    Icon(
                      Icons.error_outline,
                      size: 80,
                      color: Colors.red[400],
                    ),
                    const SizedBox(height: 16),
                    // Error message
                    Text(
                      'Error loading notes',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.red[600],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      state.message,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Retry button
                    ElevatedButton.icon(
                      onPressed: () {
                        // Retry fetching notes
                        context.read<NoteBloc>().add(const FetchNotesEvent());
                      },
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1976D2),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            } else {
              // Default state (NoteInitial) - show loading
              return const Center(
                child: CircularProgressIndicator(
                  color: Color(0xFF1976D2),
                ),
              );
            }
          },
        ),
      ),
      // Floating Action Button - for adding new notes
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigate to add note screen
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddNoteScreen(),
            ),
          );
        },
        backgroundColor: const Color(0xFF1976D2),
        child: const Icon(Icons.add),
      ),
    );
  }

  // Show delete confirmation dialog
  void _showDeleteConfirmation(BuildContext context, int noteId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Note'),
        content: const Text('Are you sure you want to delete this note?'),
        actions: [
          // Cancel button
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          // Delete button
          TextButton(
            onPressed: () {
              // Trigger delete note event
              context.read<NoteBloc>().add(DeleteNoteEvent(noteId));
              // Close dialog
              Navigator.pop(context);
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}
