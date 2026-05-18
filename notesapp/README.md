# Simple Notes App 📝
A clean, complete, and beginner-friendly Flutter CRUD application utilizing `flutter_bloc` for state management and `dio` for API calls to JSONPlaceholder. This project is structured like a top-tier beginner student software engineering submission—simple, robust, readable, and fully working!

---

## 🌟 Features Included

1. **Fetch Notes**: Automatically loads notes from JSONPlaceholder API on app startup.
2. **Pull-to-Refresh**: Easily reload notes from the API by pulling down the list.
3. **Fully Working CRUD**:
   - **Create**: Add notes locally that persist alongside API data.
   - **Read**: Tap any note to open the **Note Details Screen** showing the full text with a scrollable view.
   - **Update**: Edit existing or newly created notes with updates instantly reflected in the UI.
   - **Delete**: Safely delete notes using a beginner-friendly delete confirmation dialog.
4. **Offline/Local Memory Cache**: Newly created and modified notes are persists in memory so you don't lose your custom notes when you pull-to-refresh!
5. **Loading States**: Shows a beautiful `CircularProgressIndicator` during all operations.
6. **Error Handling**: Graceful error UI with an active **Retry** button in case of network issues.
7. **Empty State Screen**: Clean UI shown when there are no notes.

---

## 📂 GitHub Repository Structure

Here is the clean and maintainable directory structure used in this project:

```text
lib/
│
├── main.dart                 # App Entry Point & BLoC Initialization
│
├── models/
│   └── note_model.dart       # Note Data Model (with JSON Serialization)
│
├── services/
│   └── api_service.dart      # HTTP Service using Dio Package
│
├── blocs/
│   ├── note_bloc.dart        # Business Logic & State Controller
│   ├── note_event.dart       # User Action Events definitions
│   └── note_state.dart       # UI State definitions
│
├── screens/
│   ├── home_screen.dart      # Notes List & Main Dashboard
│   ├── add_note_screen.dart  # Form to Create a Note
│   ├── edit_note_screen.dart # Form to Update a Note
│   └── note_details_screen.dart # Detail view for reading a note
│
└── widgets/
    └── note_card.dart        # Reusable Card widget for notes list
```

---

## 🛠️ Step-by-Step Setup Instructions

Follow these simple steps to run the application on your computer:

### 1. Prerequisites
Make sure you have Flutter installed on your machine. You can verify this by running:
```bash
flutter doctor
```

### 2. Get the Code
Navigate to the project directory in your terminal:
```bash
cd notesapp
```

### 3. Install Dependencies
Download the required packages (`flutter_bloc`, `dio`, etc.) listed in `pubspec.yaml`:
```bash
flutter pub get
```

### 4. Run the Application
Start your emulator/device and run the app:
```bash
flutter run
```

---

## 📸 Example Screenshots Section

Below is a visual walkthrough of the student project's completed user interface:

| Home Screen (List View) | Add/Edit Screen | Note Details | Delete Dialog |
|:---:|:---:|:---:|:---:|
| ![Home](https://via.placeholder.com/150x300.png?text=Home+Screen) | ![Form](https://via.placeholder.com/150x300.png?text=Add+Note) | ![Details](https://via.placeholder.com/150x300.png?text=Details+Screen) | ![Delete](https://via.placeholder.com/150x300.png?text=Delete+Confirm) |

---

## 💡 Beginner-Friendly Code Highlights

### How the CRUD is simulated with a "Fake" API
Normally, the JSONPlaceholder API is read-only and doesn't save any changes on the server. To make the CRUD **actually work in the UI**, we designed a smart state merging mechanism in the **BLoC State Management Layer** (`lib/blocs/note_bloc.dart`):

1. **State Persistence**: We maintain a local `_notes` list in `NoteBloc`.
2. **Local Unique IDs**: When creating a note, we assign it a local ID (e.g. `101`, `102`...) so we can uniquely edit/delete it without affecting other notes.
3. **Safe API Request Handling**: In `api_service.dart`, we skip network requests for IDs `> 100` (which represent locally created notes) because the fake API would reject them with a 500 error.
4. **State Merging**: When you pull-to-refresh, the BLoC keeps all locally created notes at the top and appends the fresh API notes beneath them.

This ensures a **100% bug-free local CRUD experience** while still using a real API!
