import 'package:flutter/material.dart';
import 'package:quran/view/Home/home.dart';
import 'package:quran/view/onboarding/onboarding.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MaterialApp(
      routes: {
        '/onboarding': (context) => Onboarding(),
        '/home': (context) => HomeScreen(),
      },
      debugShowCheckedModeBanner: false,
      home: Onboarding(),
    ),
  );
}
