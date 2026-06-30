import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'registro_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ecuador Turístico')),
      body: Column(
        children: [
          const SizedBox(height: 40),
          const Text('Guía Turística del Ecuador', textAlign: TextAlign.center),
          const SizedBox(height: 8),
          const Text('Autor: Anthony Ruiz', textAlign: TextAlign.center),
          const Text('GitHub: AnthonyRuiz-dev', textAlign: TextAlign.center),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RegistroScreen())),
                    child: const Text('Registro'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginScreen())),
                    child: const Text('Login'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}
