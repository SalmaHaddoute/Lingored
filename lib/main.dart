import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/app_state.dart';
import 'providers/auth_provider.dart';
import 'screens/welcome_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/language_selection_screen.dart';
import 'screens/main_screen.dart';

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
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppState()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: MaterialApp(
        title: 'LingoRed',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: darkRed,
            brightness: Brightness.light,
          ),
          primarySwatch: Colors.red,
          primaryColor: darkRed,
          scaffoldBackgroundColor: const Color(0xFFF5F5F5),
          textTheme: const TextTheme(
            headlineLarge: TextStyle(
              color: darkRed,
              fontWeight: FontWeight.bold,
            ),
            bodyLarge: TextStyle(
              color: Colors.black87,
            ),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: darkRed,
              foregroundColor: Colors.white,
              elevation: 4,
              shadowColor: darkRed.withOpacity(0.3),
            ),
          ),
          appBarTheme: AppBarTheme(
            backgroundColor: darkRed,
            foregroundColor: Colors.white,
            elevation: 4,
            shadowColor: darkRed.withOpacity(0.3),
          ),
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
        ),
        home: const AuthWrapper(),
        routes: {
          '/login': (context) => const LoginScreen(),
          '/signup': (context) => const SignupScreen(),
          '/welcome': (context) => const WelcomeScreen(),
          '/language': (context) => const LanguageSelectionScreen(),
          '/main': (context) => const MainScreen(),
          '/profile': (context) => const ProfileScreen(),
        },
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _initializeAuth();
  }

  Future<void> _initializeAuth() async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    await authProvider.initialize();
    setState(() {
      _isInitialized = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_isInitialized) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: darkRed),
        ),
      );
    }

    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        if (authProvider.isAuthenticated) {
          return const WelcomeScreen();
        } else {
          return const LoginScreen();
        }
      },
    );
  }
}
