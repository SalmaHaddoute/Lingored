import 'package:flutter/material.dart';
import 'package:lingored/screens/welcome_screen.dart';
import 'package:lingored/providers/app_state.dart';
import 'package:provider/provider.dart';

const Color darkRed = Color(0xFFB71C1C); // Rouge foncé principal
const Color lightRed = Color(0xFFE53935); // Rouge plus clair pour les accents
const Color darkRedAccent = Color(0xFF8B0000); // Rouge très foncé

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AppState(),
      child: MaterialApp(
        title: 'LingoRed',
        theme: ThemeData(
          primaryColor: darkRed,
          colorScheme: ColorScheme.fromSwatch().copyWith(
            secondary: Colors.white,
            primary: darkRed,
            surface: Colors.white,
            onPrimary: Colors.white,
            onSecondary: darkRed,
          ),
          scaffoldBackgroundColor: const Color(0xFFF5F5F5),
          buttonTheme: ButtonThemeData(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          cardTheme: CardThemeData(
            elevation: 3,
            shadowColor: darkRed.withOpacity(0.2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: darkRed,
              foregroundColor: Colors.white,
              elevation: 3,
              shadowColor: darkRed.withOpacity(0.3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),
          appBarTheme: AppBarTheme(
            backgroundColor: darkRed,
            foregroundColor: Colors.white,
            elevation: 4,
            shadowColor: darkRed.withOpacity(0.3),
          ),
        ),
        home: const WelcomeScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
