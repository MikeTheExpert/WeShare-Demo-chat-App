import 'package:chat_app/authentication/login_page.dart';
import 'package:chat_app/authentication/profile_page.dart';
import 'package:chat_app/authentication/register_page.dart';
import 'package:chat_app/chatPages/home_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        "/": (context) => Homepage(),
        "profile_page" : (context) => ProfilePage(),
        "login" : (context) => LoginScreen(),
        "register": (context) => RegisterPage(),
      },
      title: 'Chat Up',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      //insert home here
    );
  }
}


