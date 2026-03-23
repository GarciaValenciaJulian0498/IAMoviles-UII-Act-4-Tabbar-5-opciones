import 'package:flutter/material.dart';

class BmwPagina extends StatelessWidget {
  const BmwPagina({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFE4E1),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("BMW M3", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Image.network("https://raw.githubusercontent.com/GarciaValenciaJulian0498/UII_Act3_Drawer_Rutas_Nombradas/refs/heads/main/carros/bmw.jpg"),
            const SizedBox(height: 20),
            const Text("\$19,999,000", style: TextStyle(fontSize: 22, color: Colors.black54)),
          ],
        ),
      ),
    );
  }
}