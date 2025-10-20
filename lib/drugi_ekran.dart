import 'package:flutter/material.dart';

class DrugiEkran extends StatelessWidget {
  final String korisnickiUnos;
  final String spol;

  const DrugiEkran({super.key, required this.korisnickiUnos,required this.spol});
  
 String _generirajPoruku() {
    String ime = korisnickiUnos;
    String normaliziraniSpol = spol.toLowerCase().trim();

    switch (normaliziraniSpol) {
      case 'musko':
        return 'Dobrodošao, gospodine $ime!';
      case 'zensko':
        return 'Dobrodošla, gospođo $ime!';
      default:
        return 'Pozdrav, $ime! Nedefinirana spolna kategorija.';
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Drugi ekran'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _generirajPoruku(),
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Natrag'),
            ),
          ],
        ),
      ),
    );
  }
}
