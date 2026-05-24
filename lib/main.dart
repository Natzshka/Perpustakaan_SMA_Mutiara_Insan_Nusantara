import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'screens/auth/login_screen.dart';
import 'core/route_observer.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://yiirbdzqaxrjhjodjsyv.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InlpaXJiZHpxYXhyamhqb2Rqc3l2Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3Nzg4MTk3MzEsImV4cCI6MjA5NDM5NTczMX0.ZMHgorpBgWKObBLJK-vvrvqH5hdewtGkm-38C-n-Ns0',
  );

  runApp(const LibraryApp());
}

class LibraryApp extends StatelessWidget {
  const LibraryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Library App',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      navigatorObservers: [routeObserver],
      home: const LoginScreen(),
    );
  }
}