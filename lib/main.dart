import 'package:flutter/material.dart';
import 'package:flutter_lamlai/home_screen.dart';
import 'package:flutter_lamlai/provider/auth_provider.dart';
import 'package:flutter_lamlai/screen/login_account.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => AuthProvider())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // @override
  // Widget build(BuildContext context) {
  //   return MaterialApp(home: MyProduct());
  // }
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
