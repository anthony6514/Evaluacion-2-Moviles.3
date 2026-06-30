import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});
  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  final _email = TextEditingController();
  final _pass = TextEditingController();

  void _alerta(String msg) => showDialog(
        context: context,
        builder: (_) => AlertDialog(content: Text(msg), actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))
        ]),
      );

  Future<void> _registrar() async {
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: _email.text.trim(), password: _pass.text.trim());
      _alerta('Cuenta creada con éxito');
    } on FirebaseAuthException catch (e) {
      _alerta(e.message ?? 'Error al registrar');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nueva Cuenta')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),
            TextField(controller: _email, decoration: const InputDecoration(labelText: 'Correo electrónico')),
            const SizedBox(height: 12),
            TextField(controller: _pass, obscureText: true, decoration: const InputDecoration(labelText: 'Contraseña')),
            const SizedBox(height: 24),
            Center(
              child: ElevatedButton(onPressed: _registrar, child: const Text('Crear Cuenta')),
            ),
          ],
        ),
      ),
    );
  }
}
