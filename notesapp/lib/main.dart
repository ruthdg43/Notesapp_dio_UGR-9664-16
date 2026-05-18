// Main.dart - This is where the app starts!
// Everything runs from here

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notesapp/blocs/note_bloc.dart';
import 'package:notesapp/screens/home_screen.dart';
import 'package:notesapp/services/api_service.dart';

// TIP: This is the first function that runs when you press the play button
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notes App', // App name
      debugShowCheckedModeBanner: false, // Hides the debug banner

      // Setup the look and feel of the whole app
      theme: ThemeData(
        primaryColor: const Color(0xFF1976D2), // Main blue color - 0xFF = hex color code
        useMaterial3: true, // Use the newest Material design
        
        // Make the top bar blue
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1976D2),
          elevation: 0, // No shadow
          centerTitle: true,
        ),
        
        // Make all buttons blue too
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1976D2), // Blue background
            foregroundColor: Colors.white, // White text
          ),
        ),
      ),

      // BlocProvider gives the app the ability to manage state
      // It's like the "brain" that controls everything
      home: BlocProvider(
        create: (context) => NoteBloc(
          apiService: ApiService(), // Creates connection to API
        ),
        child: const HomeScreen(), // Shows the main screen
      ),
    );
  }
}
