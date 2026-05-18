# Simple Notes App 📝

A beginner-friendly Flutter CRUD application that demonstrates modern mobile development practices. This app allows users to create, read, update, and delete notes using the JSONPlaceholder API.

## 📱 Features

✅ **Create Notes** - Add new notes with title and content  
✅ **Read Notes** - View all notes in a beautiful list  
✅ **Update Notes** - Edit existing notes  
✅ **Delete Notes** - Remove notes with confirmation dialog  
✅ **Loading States** - Shows loading indicator while fetching data  
✅ **Error Handling** - Displays user-friendly error messages  
✅ **Pull-to-Refresh** - Refresh notes by pulling down the list  
✅ **Empty State** - Shows helpful message when no notes exist  
✅ **Modern UI** - Clean Material Design interface with blue theme  

## 🏗️ Project Structure

```
lib/
├── main.dart                    # App entry point and theme setup
├── models/
│   └── note_model.dart          # Note data model with JSON conversion
├── services/
│   └── api_service.dart         # API communication with Dio
├── blocs/
│   ├── note_bloc.dart           # Business logic component
│   ├── note_event.dart          # User actions/events
│   └── note_state.dart          # App states
├── screens/
│   ├── home_screen.dart         # Main screen with notes list
│   ├── add_note_screen.dart     # Screen to create new notes
│   └── edit_note_screen.dart    # Screen to edit existing notes
└── widgets/
    └── note_card.dart           # Reusable note display widget
```

## 🛠️ Technology Stack

- **Flutter** - UI Framework
- **Bloc** - State Management (BLoC Pattern)
- **Dio** - HTTP Client for API requests
- **JSONPlaceholder** - Mock API for testing
- **Material Design** - UI Components

## 📖 Getting Started

### Prerequisites

Before you begin, ensure you have the following installed:
- Flutter (Latest stable version)
- Dart SDK
- Android Studio / Xcode (for running the app)

### Installation Steps

1. **Clone or Download the Project**
   ```bash
   cd notesapp
   ```

2. **Install Dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the App**
   ```bash
   flutter run
   ```

### API Configuration

The app uses **JSONPlaceholder API** for demo purposes:
- **Base URL**: `https://jsonplaceholder.typicode.com`
- **Endpoint Used**: `/posts` (treats posts as notes)

The API mapping:
- `title` → Note Title
- `body` → Note Content
- `id` → Note ID
- `userId` → User ID (demo user 1)

## 💻 Code Examples

### 1. Creating a Note (User Action)

```dart
// Trigger create note event from UI
context.read<NoteBloc>().add(
  CreateNoteEvent(
    title: 'My First Note',
    body: 'This is the note content',
  ),
);
```

### 2. API Service - Making Requests

```dart
// Fetch notes from API
final notes = await apiService.fetchNotes();

// Create a new note
final newNote = await apiService.createNote(
  title: 'Title',
  body: 'Content',
);
```

### 3. BLoC - Handling Events

```dart
// BLoC processes events and emits states
on<CreateNoteEvent>((event, emit) async {
  try {
    emit(const NoteLoading()); // Show loading
    final note = await apiService.createNote(...);
    emit(NoteSuccess([note, ...notes])); // Show success
  } catch (e) {
    emit(NoteError('Failed: $e')); // Show error
  }
});
```

### 4. UI - Building with BLoC

```dart
BlocBuilder<NoteBloc, NoteState>(
  builder: (context, state) {
    if (state is NoteLoading) {
      return CircularProgressIndicator();
    } else if (state is NoteSuccess) {
      return ListView.builder(
        itemCount: state.notes.length,
        itemBuilder: (context, index) => NoteCard(
          note: state.notes[index],
        ),
      );
    } else if (state is NoteError) {
      return ErrorWidget(message: state.message);
    }
    return SizedBox();
  },
);
```

## 🎯 Understanding the BLoC Pattern

The app uses the **BLoC (Business Logic Component)** pattern:

1. **Event** - User action (e.g., "Create Note")
   ```dart
   context.read<NoteBloc>().add(CreateNoteEvent(...));
   ```

2. **BLoC** - Processes event and makes API call
   ```dart
   on<CreateNoteEvent>((event, emit) async { ... });
   ```

3. **State** - Result of processing (Loading, Success, Error)
   ```dart
   emit(NoteLoading());
   emit(NoteSuccess(notes));
   ```

4. **UI** - Updates based on state
   ```dart
   BlocBuilder<NoteBloc, NoteState>(...);
   ```

## 🔄 Data Flow Diagram

```
┌─────────────────┐
│   User Action   │ (Tap button, refresh)
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│ BLoC Event      │ (CreateNoteEvent, DeleteNoteEvent)
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│ API Service     │ (Make HTTP request)
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│ BLoC State      │ (NoteLoading, NoteSuccess, NoteError)
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│ UI Update       │ (Show loading, list, or error)
└─────────────────┘
```

## 📝 File Descriptions

### `lib/main.dart`
- App entry point
- Sets up BLoC provider
- Configures Material theme with blue color scheme
- Initializes API service

### `lib/models/note_model.dart`
- Dart class representing a note
- `fromJson()` - Converts API JSON to Note object
- `toJson()` - Converts Note object to JSON
- `copyWith()` - Creates a modified copy of the note

### `lib/services/api_service.dart`
- Handles all HTTP communication
- `fetchNotes()` - GET request to retrieve all notes
- `createNote()` - POST request to create a note
- `updateNote()` - PUT request to update a note
- `deleteNote()` - DELETE request to remove a note
- Includes error handling and timeout settings

### `lib/blocs/note_bloc.dart`
- Core business logic
- Processes user events
- Makes API calls via ApiService
- Emits states for UI to display
- Manages in-memory note list

### `lib/blocs/note_event.dart`
- `FetchNotesEvent` - Load all notes
- `CreateNoteEvent` - Create new note
- `UpdateNoteEvent` - Update existing note
- `DeleteNoteEvent` - Remove a note

### `lib/blocs/note_state.dart`
- `NoteInitial` - App just started
- `NoteLoading` - Data is loading
- `NoteSuccess` - Data loaded successfully
- `NoteError` - Error occurred

### `lib/screens/home_screen.dart`
- Main screen showing all notes
- Floating button to add new notes
- Pull-to-refresh functionality
- Delete confirmation dialog
- Loading, success, and error states

### `lib/screens/add_note_screen.dart`
- Screen to create new notes
- Text fields for title and content
- Form validation
- Save and cancel buttons

### `lib/screens/edit_note_screen.dart`
- Screen to edit existing notes
- Pre-populated with current note data
- Update and cancel buttons
- Same validation as add screen

### `lib/widgets/note_card.dart`
- Reusable widget displaying a single note
- Shows title and preview of content
- Edit and delete buttons
- Rounded corners and shadow

## 🎓 Learning Points

This project teaches beginner students:

1. **State Management** - How to manage app state with BLoC
2. **API Integration** - Making HTTP requests with Dio
3. **CRUD Operations** - Create, Read, Update, Delete patterns
4. **Flutter Widgets** - Material Design components
5. **Error Handling** - Showing user-friendly error messages
6. **Navigation** - Moving between screens
7. **Forms** - Handling user input and validation
8. **Null Safety** - Using Dart's null safety features
9. **Code Organization** - Separating concerns (Models, Services, BLoC, UI)
10. **Async/Await** - Handling asynchronous operations

## 🐛 Troubleshooting

### Dependencies not found
```bash
flutter pub get
flutter pub upgrade
```

### API requests failing
- Check your internet connection
- Verify JSONPlaceholder API is accessible
- Check Dio error messages in debug console

### App crashes on startup
- Run `flutter clean`
- Run `flutter pub get` again
- Delete build folders

### Hot reload not working
- Use Hot Restart instead (Ctrl+Shift+F5)
- Or stop and restart the app

## 📚 Code Comments

All files include beginner-friendly comments explaining:
- What each section does
- Why certain patterns are used
- How to extend the functionality

## 🚀 Future Enhancements

Students can extend this app with:
- Local database (SQLite/Hive) to store notes offline
- User authentication
- Search functionality
- Note categories/tags
- Dark mode theme
- Export notes to PDF
- Cloud synchronization

## 📄 License

This project is open source and available for educational purposes.

## 👨‍🎓 For Beginners

If you're new to Flutter:

1. Read the comments in the code files
2. Try modifying colors (0xFF1976D2 is the blue color)
3. Add new fields to the Note model
4. Try changing the UI layout
5. Experiment with adding new buttons/features

**Don't be afraid to break things - that's how you learn!** 🎉

## ❓ FAQ

**Q: Why use BLoC instead of setState?**
A: BLoC is better for managing complex app state and is scalable for larger apps.

**Q: Can I use a real database instead of API?**
A: Yes! Replace ApiService calls with local database queries.

**Q: How do I deploy this to play store?**
A: See Flutter's official deployment guide.

**Q: Is this production-ready?**
A: This is an educational project. For production, add security, better error handling, and offline support.

---

**Happy Coding! 💻** ✨

For questions or improvements, feel free to contribute or reach out!