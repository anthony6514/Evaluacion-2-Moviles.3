import 'package:flutter/material.dart';
import 'gastronomia_screen.dart';
import 'ciudades_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _i = 0;
  final _tabs = const [GastronomiaScreen(), CiudadesScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _tabs[_i],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _i,
        onTap: (v) => setState(() => _i = v),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.circle), label: 'Gastronomía'),
          BottomNavigationBarItem(icon: Icon(Icons.circle), label: 'Ciudades'),
        ],
      ),
    );
  }
}
