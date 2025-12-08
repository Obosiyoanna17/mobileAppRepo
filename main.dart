import 'package:flutter/material.dart';
import 'package:first_mobile_app/Screen/login_screen.dart';
  // 👈 IMPORT YOUR LOGIN FILE (Project name/ Folder/ file)

//  This is where the app starts. flutter starts the app from here and shows whatever screen you set as home.
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),

      // instance of login widget. It is the initial screen displayed when the app opens, show the login screen.
      home: const Login(),
    );
  }
}
