import 'package:flutter/material.dart';
import 'access_code_screen.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.language, size: 80),
            const SizedBox(height: 24),
            const Text(
              'Seleccione su idioma',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AccessCodeScreen(),
                  ),
                );
              },
              child: const Text('Español'),
            ),
            TextButton(
              onPressed: () {},
              child: const Text('English'),
            ),
          ],
        ),
      ),
    );
  }
}
