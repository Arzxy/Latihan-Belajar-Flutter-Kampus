import 'package:flutter/material.dart';

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Informasi'),
      ),
      body: const Center(
        child: Text(
          'Ini adalah halaman informasi aplikasi.',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}