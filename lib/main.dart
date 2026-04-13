// ✅ Fixed
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';          // ← missing
import 'firebase_options.dart';                             // ← missing
import 'screens/main_navigation_screen.dart';

void main() async {                                         // ← missing async
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const QulayXaritaApp());
}

class QulayXaritaApp extends StatelessWidget {
  const QulayXaritaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Qulay Muhit Xarita',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xffF4F7FB),
      ),
      home: const MainNavigationScreen(),
    );
  }
}