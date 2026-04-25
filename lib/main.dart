import 'package:flutter/material.dart';
import 'package:hungry_app/splash.dart';

import 'features/auth/view/login_view.dart';
import 'features/auth/view/signup_view.dart';

void main() {
  runApp(HungryApp());
}

class HungryApp extends StatelessWidget {
  const HungryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: SignupView());
  }
}
