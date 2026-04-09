import 'package:firstapp/Screens/main_shell.dart';
import 'package:firstapp/Screens/splashScreen.dart';
import 'package:firstapp/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: MaterialApp(
        title: 'Arena',
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark(useMaterial3: true).copyWith(
          scaffoldBackgroundColor: const Color(0xFF121212),
          colorScheme: const ColorScheme.dark(
            primary: Color(0xFF2ECC71),
            secondary: Color(0xFF2ECC71),
          ),
        ),
        routes: {
          '/home': (context) => const MainShell(),
        },
        home: splashScreen(),
      ),
    );
  }
}


