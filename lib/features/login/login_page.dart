import 'package:flutter/material.dart';
import 'package:flutter_login/flutter_login.dart';
import 'package:oago/features/connection/connection_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  Future<String?> _authUser(LoginData data) async {
    // Replace this with your own login logic
    debugPrint('Username: ${data.name}, Password: ${data.password}');
    if (data.name != 'admin' || data.password != '1234') {
      return 'Invalid credentials';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return FlutterLogin(
      title: '',
      // logo: const AssetImage('assets/logo.png'), // Optional
      onLogin: _authUser,
      onSignup: (_) => Future.value(''),
      onRecoverPassword: (_) => Future.value(''),
      onSubmitAnimationCompleted: () {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const ConnectionPage()),
        );
      },
      theme: LoginTheme(
        primaryColor: Colors.indigo.shade600,
        accentColor: Colors.white,
        pageColorLight: Colors.indigo.shade50,
        cardTheme: const CardTheme(
          elevation: 0,
          margin: EdgeInsets.symmetric(horizontal: 30, vertical: 60),
        ),
        beforeHeroFontSize: 20,
        afterHeroFontSize: 20,
        buttonTheme: const LoginButtonTheme(
          backgroundColor: Colors.indigo,
          highlightColor: Colors.indigoAccent,
          splashColor: Colors.indigoAccent,
          elevation: 5.0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(30)),
          ),
        ),
        inputTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.0),
            borderSide: BorderSide.none,
          ),
        ),
        titleStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 22,
          color: Colors.indigo,
        ),
      ),
      messages: LoginMessages(
        userHint: 'Username',
        passwordHint: 'Password',
        loginButton: 'LOGIN',
        confirmPasswordHint: '',
        recoverPasswordButton: '',
        goBackButton: '',
        signUpSuccess: '',
      ),
      hideForgotPasswordButton: true,
      // hideSignUpButton: true,
      userType: LoginUserType.name,
      userValidator: (value) {
        if (value == null || value.isEmpty) return 'Enter your username';
        return null;
      },
      passwordValidator: (value) {
        if (value == null || value.isEmpty) return 'Enter your password';
        return null;
      },
      showDebugButtons: false,
    );
  }
}

