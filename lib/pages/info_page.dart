import 'package:flutter/material.dart';

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Information Page'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'About This App',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text(
              'This is a demonstration of Flutter development focusing on Forms, Navigation, and SQLite database interaction.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 24),
            const Text(
              'Features:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            const ListTile(
              leading: Icon(Icons.check_circle, color: Colors.blue),
              title: Text('Form Validation'),
            ),
            const ListTile(
              leading: Icon(Icons.check_circle, color: Colors.blue),
              title: Text('Material 3 Design'),
            ),
            const ListTile(
              leading: Icon(Icons.check_circle, color: Colors.blue),
              title: Text('SQLite Integration'),
            ),
            const ListTile(
              leading: Icon(Icons.check_circle, color: Colors.blue),
              title: Text('Navigation & Routing'),
            ),

            const Spacer(),

            Center(
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Back to Main Menu'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}