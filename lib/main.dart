import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'pages/landing_page.dart';
import 'pages/application_form.dart';
import 'pages/admin_login.dart';
import 'pages/admin_dashboard.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://zcwrvshmmdfkpnoeevto.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inpjd3J2c2htbWRma3Bub2VldnRvIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDgzMDEwNDMsImV4cCI6MjA2Mzg3NzA0M30.x6-arJmXxJGo4tMVieCtFhQ5cxHG5O77lW3IqcByO1U',
  );

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TES Scholarship',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => LandingPage(),
        '/application': (context) => ApplicationForm(),
        '/admin-login': (context) => AdminLogin(),
        '/admin-dashboard': (context) => AdminDashboard(),
      },
    );
  }
}
