// Add Note Screen - Where you create a new note
// Pretty straightforward - just type a title and content, then save!

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notesapp/blocs/note_bloc.dart';

class AddNoteScreen extends StatefulWidget {
  const AddNoteScreen({super.key});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  // These let us read what the user typed in the text fields
  // TextEditingController = "get the text from an input field"
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _bodyController = TextEditingController();

  // Shows or hides the loading spinner
  bool _isLoading = false;

  @override
  void dispose() {
    // Important: Clean up when leaving this screen
    // Think of it like closing a document when you're done
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Add New Note',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: const Color(0xFF1976D2),
        elevation: 0,
      ),
      body: BlocListener<NoteBloc, NoteState>(
        // Listen for updates from the BLoC
        // When the note is saved, we'll know it here
        listener: (context, state) {
          if (state is NoteSuccess) {
            // Yay! The note was saved!
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Note saved! 🎉'),
                backgroundColor: Colors.green,
                duration: Duration(seconds: 2),
              ),
            );
            // Go back to the home screen
            Navigator.pop(context);
          } else if (state is NoteError) {
            // Oops - something went wrong
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error: ${state.message}'),
                backgroundColor: Colors.red,
              ),
            );
            // Turn off the loading spinner
            setState(() => _isLoading = false);
          } else if (state is NoteLoading) {
            // The API is processing the request... show a spinner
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

              // Buttons Row - Save and Cancel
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

                  // Save Button - blue background
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _createNote,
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
                          : const Text('Save Note'),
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

  // Save the note to the API
  void _createNote() {
    // Get what the user typed and remove extra spaces
    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();

    // Make sure user filled in a title
    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a title'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    // Make sure user filled in the content too
    if (body.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter some content'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    // Send the new note to the BLoC which will save it
    context.read<NoteBloc>().add(
      CreateNoteEvent(
        title: title,
        body: body,
      ),
    );
  }
}
