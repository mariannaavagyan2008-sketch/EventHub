import 'package:flutter/material.dart';
import 'data.dart';
import 'main_shell.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainShell()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.groups, size: 70, color: navyColor),
            SizedBox(height: 8),
            Text(
              'EventHub',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: navyColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}