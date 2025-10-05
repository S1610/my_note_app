import 'package:flutter/material.dart';
import 'package:my_note_app/features/auth/presentation/pages/login_page.dart';
import 'package:my_note_app/features/auth/presentation/pages/register_page.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  bool showLoginPage = true;

  void togglepages(){
    setState(() {
      showLoginPage = !showLoginPage;
    });
  }
  @override
  Widget build(BuildContext context) {
    if (showLoginPage){
      return LoginPage(togglePages: togglepages);
    } else{
      return RegisterPage(togglePages: togglepages);
    }
  }
}