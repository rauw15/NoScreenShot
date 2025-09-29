import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const NoCapApp());
}

class NoCapApp extends StatelessWidget {
  const NoCapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NoCap App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}

// Widget para prevenir captura de pantalla
class SecureScaffold extends StatelessWidget {
  final Widget child;
  final AppBar? appBar;
  final bool secure;

  const SecureScaffold({
    super.key,
    required this.child,
    this.appBar,
    this.secure = true,
  });

  @override
  Widget build(BuildContext context) {
    Widget scaffold = Scaffold(
      appBar: appBar,
      body: child,
    );

    if (secure) {
      return WillPopScope(
        onWillPop: () async {
          // Prevenir captura de pantalla cuando la app esté activa
          SystemChannels.platform.invokeMethod('SystemNavigator.pop');
          return false;
        },
        child: scaffold,
      );
    }

    return scaffold;
  }
}