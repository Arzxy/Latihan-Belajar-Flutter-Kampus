import 'package:flutter/material.dart';

import 'form_page.dart';
import 'info_page.dart';

class HomePage extends StatelessWidget {
  // Konstruktor untuk HomePage.
  const HomePage({super.key});

  @override
  // Fungsi build untuk membangun tampilan Menu Utama.
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Main Menu | meeting 5'),
        centerTitle: true,
      ), // AppBar
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Menu 1: Form Input
            ElevatedButton.icon(
              onPressed: () {
                // Navigasi ke halaman form
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FormPage(),
                  ),
                );
              },
              icon: const Icon(Icons.edit),
              label: const Text('Menu 1: Form Input'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(250, 50),
              ),
            ),
            const SizedBox(height: 24),

            // Menu 2: Information
            ElevatedButton.icon(
              onPressed: () {
                // Navigasi ke halaman informasi
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const InfoPage(),
                  ),
                );
              },
              icon: const Icon(Icons.info),
              label: const Text('Menu 2: Information'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(250, 50),
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}