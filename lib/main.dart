import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MigrantApp());
}

/// =======================
/// APP ROOT
/// =======================
class MigrantApp extends StatefulWidget {
  const MigrantApp({super.key});

  @override
  State<MigrantApp> createState() => _MigrantAppState();
}

class _MigrantAppState extends State<MigrantApp> {
  Locale _locale = const Locale('es');

  void setLocale(Locale locale) {
    setState(() => _locale = locale);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Apoyo y Derechos Migrantes USA',
      locale: _locale,
      theme: AppTheme.lightTheme,
      home: LanguageSelectScreen(onLocaleSelected: setLocale),
    );
  }
}

/// =======================
/// THEME (ACLU STYLE)
/// =======================
class AppTheme {
  static const Color primaryBlue = Color(0xFF0B50DA);
  static const Color emergencyRed = Color(0xFFDC2626);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryBlue,
        primary: primaryBlue,
      ),
      scaffoldBackgroundColor: const Color(0xFFF5F6F8),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryBlue,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}

/// =======================
/// SCREEN 1: LANGUAGE SELECT
/// =======================
class LanguageSelectScreen extends StatelessWidget {
  final void Function(Locale) onLocaleSelected;

  const LanguageSelectScreen({super.key, required this.onLocaleSelected});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Language / Idioma')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.language, size: 72),
            const SizedBox(height: 24),
            const Text(
              'Seleccione su idioma\nSelect your language',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                onLocaleSelected(const Locale('es'));
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const AccessCodeScreen()),
                );
              },
              child: const Text('Español'),
            ),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: () {
                onLocaleSelected(const Locale('en'));
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const AccessCodeScreen()),
                );
              },
              child: const Text('English'),
            ),
          ],
        ),
      ),
    );
  }
}

/// =======================
/// SCREEN 2: ACCESS CODE
/// =======================
class AccessCodeScreen extends StatefulWidget {
  const AccessCodeScreen({super.key});

  @override
  State<AccessCodeScreen> createState() => _AccessCodeScreenState();
}

class _AccessCodeScreenState extends State<AccessCodeScreen> {
  late String generatedCode;
  final TextEditingController controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    generatedCode = _generateCode();
  }

  String _generateCode() {
    final rand = Random();
    return (100000 + rand.nextInt(900000)).toString();
  }

  void _verify() {
    if (controller.text == generatedCode) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Código incorrecto')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Acceso Seguro')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock, size: 64),
            const SizedBox(height: 16),
            const Text(
              'Ingrese su código de acceso',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Código generado: $generatedCode\n(solo para pruebas)',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              maxLength: 6,
              textAlign: TextAlign.center,
              decoration: const InputDecoration(
                hintText: '000000',
                counterText: '',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _verify,
              child: const Text('Verificar y Entrar'),
            ),
          ],
        ),
      ),
    );
  }
}

/// =======================
/// SCREEN 3: HOME (BASE)
/// =======================
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Apoyo Migrante')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.emergencyRed,
              ),
              icon: const Icon(Icons.warning),
              label: const Text('🚨 ICE ME DETUVO'),
              onPressed: () {},
            ),
            const SizedBox(height: 24),
            const Text(
              'Servicios de Apoyo',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const ListTile(
              leading: Icon(Icons.gavel),
              title: Text('Conoce tus Derechos'),
            ),
            const ListTile(
              leading: Icon(Icons.checklist),
              title: Text('ICE Checklist'),
            ),
            const ListTile(
              leading: Icon(Icons.group),
              title: Text('Contactos de Confianza'),
            ),
            const ListTile(
              leading: Icon(Icons.badge),
              title: Text('Mis Abogados'),
            ),
          ],
        ),
      ),
    );
  }
}
