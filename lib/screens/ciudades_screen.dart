import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class CiudadesScreen extends StatefulWidget {
  const CiudadesScreen({super.key});
  @override
  State<CiudadesScreen> createState() => _CiudadesScreenState();
}

class _CiudadesScreenState extends State<CiudadesScreen> {
  List _ciudades = [];

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final r = await http.get(Uri.parse('https://jritsqmet.github.io/web-api/ciudades2.json'));
    if (r.statusCode == 200) {
      setState(() => _ciudades = jsonDecode(r.body)['ciudades']);
    }
  }

  void _detalle(Map c) {
    final info = c['informacion'];
    final atracciones = (info['atracciones_turisticas'] as List).join('\n');
    final actividades = (info['actividades'] as List).join('\n');
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(c['nombre']),
        content: Text(
          'Provincia: ${c['provincia']}\n'
          'Población: ${info['poblacion']}\n'
          'Altitud: ${info['altitud']}\n\n'
          'Atracciones:\n$atracciones\n\n'
          'Actividades:\n$actividades',
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cerrar'))],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lista de Ciudades'), automaticallyImplyLeading: false),
      body: _ciudades.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _ciudades.length,
              itemBuilder: (_, i) {
                final c = _ciudades[i];
                final imagen = c['informacion']['imagen'];
                return ListTile(
                  leading: Image.network(imagen, width: 50, height: 50, fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported)),
                  title: Text(c['nombre']),
                  subtitle: Text(c['provincia']),
                  onTap: () => _detalle(c),
                );
              },
            ),
    );
  }
}
