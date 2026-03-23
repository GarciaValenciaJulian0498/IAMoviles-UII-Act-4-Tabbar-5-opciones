import 'package:flutter/material.dart';
import 'mis_paginas_tab/inicio.dart';
import 'mis_paginas_tab/bmw.dart';
import 'mis_paginas_tab/trx.dart';
import 'mis_paginas_tab/trx_black.dart';
import 'mis_paginas_tab/toyota.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp(); // Descomenta cuando configures Firebase
  runApp(const MiTiendaApp());
}

class MiTiendaApp extends StatelessWidget {
  const MiTiendaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Venta de Autos',
      theme: ThemeData(primarySwatch: Colors.cyan),
      initialRoute: '/',
      routes: {
        '/': (context) => const PantallaPrincipalTab(),
        '/inicio': (context) => const Inicio(),
        '/bmw': (context) => const BmwPagina(),
        '/trx': (context) => const TrxPagina(),
        '/trx_black': (context) => const TrxBlackPagina(),
        '/toyota': (context) => const ToyotaPagina(),
      },
    );
  }
}

class PantallaPrincipalTab extends StatefulWidget {
  const PantallaPrincipalTab({super.key});

  @override
  State<PantallaPrincipalTab> createState() => _PantallaPrincipalTabState();
}

class _PantallaPrincipalTabState extends State<PantallaPrincipalTab> {
  int _selectedIndex = 0;
  final List<Widget> _paginas = [
    const Inicio(),
    const BmwPagina(),
    const TrxPagina(),
    const TrxBlackPagina(),
    const ToyotaPagina(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _paginas[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.lightBlueAccent,
        selectedItemColor: Colors.white,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Inicio"),
          BottomNavigationBarItem(icon: Icon(Icons.directions_car), label: "BMW"),
          BottomNavigationBarItem(icon: Icon(Icons.flash_on), label: "TRX"),
          BottomNavigationBarItem(icon: Icon(Icons.security), label: "TRX Black"),
          BottomNavigationBarItem(icon: Icon(Icons.airport_shuttle), label: "Toyota"),
        ],
      ),
    );
  }
}