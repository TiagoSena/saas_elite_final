import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:saas_elite_final/views/home_view.dart';
import 'package:saas_elite_final/views/login_view.dart';
import 'package:saas_elite_final/services/auth_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PropTech App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: AuthService().isLoggedIn() ? HomeView() : LoginView(),
    );
  }
}
