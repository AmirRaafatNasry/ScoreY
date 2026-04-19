import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scorey/firebase_options.dart';
import 'package:scorey/screens/landing_page.dart';
import 'package:scorey/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const ScoreYApp());
}

class ScoreYApp extends StatelessWidget {
  const ScoreYApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ScoreY',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const LandingPage(),
    );
  }
}
/Users/youssef/development/ScoreY/build/app/outputs/flutter-apk/app-release.apk