import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class GastronomiaScreen extends StatefulWidget {
  const GastronomiaScreen({super.key});
  @override
  State<GastronomiaScreen> createState() => _GastronomiaScreenState();
}

class _GastronomiaScreenState extends State<GastronomiaScreen> {
  final _ciudad = TextEditingController();
  final _plato = TextEditingController();
  final _id = TextEditingController();

  void _alerta(String msg) => showDialog(
        context: context,
        builder: (_) => AlertDialog(content: Text(msg), actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))
        ]),
      );

  Future<void> _guardar() async {
    if (_ciudad.text.isEmpty || _plato.text.isEmpty || _id.text.isEmpty) {
      _alerta('Todos los campos son obligatorios'); return;
    }
    await FirebaseDatabase.instance.ref('gastronomia').push().set({
      'id_platillo': _id.text.trim(),
      'plato_tipico': _plato.text.trim(),
      'ciudad': _ciudad.text.trim(),
    });
    _ciudad.clear(); _plato.clear(); _id.clear();
    _alerta('Platillo registrado');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gastronomía'), automaticallyImplyLeading: false),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 10),
            TextField(controller: _ciudad, decoration: const InputDecoration(labelText: 'Ciudad')),
            const SizedBox(height: 12),
            TextField(controller: _plato, decoration: const InputDecoration(labelText: 'Plato Típico')),
            const SizedBox(height: 12),
            TextField(controller: _id, decoration: const InputDecoration(labelText: 'ID del Platillo')),
            const SizedBox(height: 20),
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(onPressed: _guardar, child: const Text('Guardar')),
            ),
          ],
        ),
      ),
    );
  }
}
