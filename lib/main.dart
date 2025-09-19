import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/quiz_provider.dart';
import 'providers/question_provider.dart';
import 'providers/audio_provider.dart';
import 'providers/reading_provider.dart';
import 'screens/home_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/result_screen.dart';
import 'screens/admin_login_screen.dart';
import 'screens/admin_panel_screen.dart';
import 'screens/add_edit_question_screen.dart';
import 'screens/cefr_screen.dart';
import 'screens/listening_screen.dart';
import 'screens/reading_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => QuizProvider()),
        ChangeNotifierProvider(create: (_) => QuestionProvider()),
        ChangeNotifierProvider(create: (_) => AudioProvider()),
        ChangeNotifierProvider(create: (_) => ReadingProvider()),
      ],
      child: MaterialApp(
        title: 'Itqontaliym',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'Roboto',
          scaffoldBackgroundColor: const Color(0xFF0A1931),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF0A1931),
            brightness: Brightness.dark,
            primary: const Color(0xFF0A1931),
            secondary: const Color(0xFFFFD700),
            surface: const Color(0xFF0A1931),
            onPrimary: const Color(0xFFFFD700),
            onSecondary: const Color(0xFF0A1931),
            onSurface: Colors.white,
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF0A1931),
            foregroundColor: Color(0xFFFFD700),
            titleTextStyle: TextStyle(
              color: Color(0xFFFFD700),
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE65100),
              foregroundColor: Colors.white,
              textStyle: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          cardTheme: const CardThemeData(
            color: Color(0xFF1A2332),
            surfaceTintColor: Color(0xFF1A2332),
          ),
          textTheme: const TextTheme(
            bodyLarge: TextStyle(color: Colors.white),
            bodyMedium: TextStyle(color: Colors.white),
            titleLarge: TextStyle(color: Color(0xFFFFD700)),
            titleMedium: TextStyle(color: Color(0xFFFFD700)),
            headlineSmall: TextStyle(color: Color(0xFFFFD700)),
          ),
        ),
        home: const HomeScreen(),
        routes: {
          '/home': (context) => const HomeScreen(),
          '/quiz': (context) => const QuizScreen(),
          '/result': (context) => const ResultScreen(),
          '/admin-login': (context) => const AdminLoginScreen(),
          '/admin-panel': (context) => const AdminPanelScreen(),
          '/add-edit-question': (context) => const AddEditQuestionScreen(),
          '/cefr': (context) => const CefrScreen(),
          '/listening': (context) => const ListeningScreen(),
          '/reading': (context) => const ReadingScreen(),
        },
      ),
    );
  }
}
