import 'package:flutter/material.dart';
import 'student_page.dart';
import 'home_page.dart';
import 'add_subject_page.dart';
import 'subject.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

List<Subject> subjects = [];

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://paaukxvjwmfnbndjbpfh.supabase.co',
    anonKey: 'sb_publishable_pCB4EGoGmZlHFE6asYmwrg_XgegrsuV',
  );

  runApp(const GPAApp());
}


class GPAApp extends StatelessWidget {
  const GPAApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GPA Calculator',
      theme: ThemeData(
        primaryColor: const Color(0xff2563EB),
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.indigo),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const StudentPage(),
        '/home': (context) => HomePage(),
        '/add': (context) => AddSubjectPage(),
      },
    );
  }
}
