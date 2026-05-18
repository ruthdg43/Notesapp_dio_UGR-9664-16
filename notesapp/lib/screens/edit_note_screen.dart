// Edit Note Screen - Modify an existing note
// Load the note, change what you want, and save!

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notesapp/blocs/note_bloc.dart';
import 'package:notesapp/models/note_model.dart';

class EditNoteScreen extends StatefulWidget {
  // The note to edit
  final Note note;

  const EditNoteScreen({
    super.key,
    required this.note,
  });

  @override
  State<EditNoteScreen> createState() => _EditNoteScreenState();
}

class _EditNoteScreenState extends State<EditNoteScreen> {
  // These let us read and update the note fields
  // We use 'late' because we set them in initState()
  late TextEditingController _titleController;
  late TextEditingController _bodyController;

  // Shows or hides the loading spinner
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Fill the text fields with the note's current data
    _titleController = TextEditingController(text: widget.note.title);
    _bodyController = TextEditingController(text: widget.note.body);
  }

  @override
  void dispose() {
    // Clean up when leaving - just like with add_note_screen
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Edit Note',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: const Color(0xFF1976D2),
        elevation: 0,
      ),
      body: BlocListener<NoteBloc, NoteState>(
        // Wait for updates from BLoC
        // When the note is updated, we'll know here
        listener: (context, state) {
          if (state is NoteSuccess) {
            // Perfect! The note was updated
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Note updated! ✅'),
                backgroundColor: Colors.green,
                duration: Duration(seconds: 2),
              ),
            );
            // Go back to see the updated note
            Navigator.pop(context);
          } else if (state is NoteError) {
            // Something went wrong
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error: ${state.message}'),
                backgroundColor: Colors.red,
              ),
            );
            // Turn off spinner
            setState(() => _isLoading = false);
          } else if (state is NoteLoading) {
            // The API is updating... show spinner
            setState(() => _isLoading = true);
          }
        },
        child: SingleChildScrollView(
          // Allows scrolling if content overflows
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title Label
              const Text(
                'Note Title',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),

              // Title Input Field
              TextField(
                controller: _titleController,
                decoration: InputDecoration(
                  hintText: 'Enter note title',
                  hintStyle: TextStyle(color: Colors.grey[400]),
                  filled: true,
                  fillColor: Colors.grey[100],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.all(16),
                ),
                style: const TextStyle(fontSize: 16),
                // Prevent title from being too long
                maxLines: 1,
              ),
              const SizedBox(height: 24),

              // Body Label
              const Text(
                'Note Content',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),

              // Body Input Field
              TextField(
                controller: _bodyController,
                decoration: InputDecoration(
                  hintText: 'Enter note content',
                  hintStyle: TextStyle(color: Colors.grey[400]),
                  filled: true,
                  fillColor: Colors.grey[100],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.all(16),
                ),
                style: const TextStyle(fontSize: 16),
                // Allow multiple lines for content
                maxLines: 8,
                minLines: 6,
              ),
              const SizedBox(height: 32),

              // Buttons Row - Update and Cancel
              Row(
                children: [
                  // Cancel Button - outline style
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _isLoading
                          ? null
                          : () {
                              // Go back without saving
                              Navigator.pop(context);
                            },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 16),

                  // Update Button - blue background
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _updateNote,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1976D2),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: _isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          : const Text('Update Note'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Method to update the note
  void _updateNote() {
    // Get values from text controllers
    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();

    // Validate that both fields are not empty
    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a title'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    if (body.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter note content'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    // Trigger update note event in BLoC
    context.read<NoteBloc>().add(
      UpdateNoteEvent(
        id: widget.note.id,
        title: title,
        body: body,
      ),
    );
  }
}
