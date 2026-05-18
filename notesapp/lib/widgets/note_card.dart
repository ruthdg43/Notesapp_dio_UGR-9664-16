// Note Card Widget - Shows a single note  
// This widget is reused for each note in the list

import 'package:flutter/material.dart';
import 'package:notesapp/models/note_model.dart';

class NoteCard extends StatelessWidget {
  // The note we're displaying
  final Note note;

  // Callback when edit is tapped
  final VoidCallback onEdit;

  // Callback when delete is tapped
  final VoidCallback onDelete;

  const NoteCard({
    super.key,
    required this.note,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      // Rounded corners + shadow = looks nice!
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // The note's title - big and bold
            Text(
              note.title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1976D2), // Blue - matches the theme
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis, // Cut off with "..." if too long
            ),
            const SizedBox(height: 8), // Space between title and preview

            // Preview of the note's content
            Text(
              note.body,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
              maxLines: 3, // Show only 3 lines of content
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 12), // Space before buttons

            // Edit and Delete buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // Edit button - blue
                ElevatedButton.icon(
                  onPressed: onEdit,
                  icon: const Icon(Icons.edit, size: 18),
                  label: const Text('Edit'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                  ),
                ),
                const SizedBox(width: 8), // Space between buttons

                // Delete button - red
                ElevatedButton.icon(
                  onPressed: onDelete,
                  icon: const Icon(Icons.delete, size: 18),
                  label: const Text('Delete'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
